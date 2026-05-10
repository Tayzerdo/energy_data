import os
import pandas as pd
import requests
from dotenv import load_dotenv

# --- CONFIGURATION ---
load_dotenv("api_key.env")
DATA_DIR = "data"
EMBER_API_KEY = os.getenv("EMBER_API_KEY")

def save_to_parquet(df, file_name,project_folder, source):
    """Handles consistent saving logic and adds the source column."""
    os.makedirs(DATA_DIR, exist_ok=True)
    
    # Apply the source label passed from the main caller
    df['source'] = source
    
    # Standardize column names
    df.columns = [str(col).replace(" ", "_").lower() for col in df.columns]
    
    file_path = os.path.join(DATA_DIR, f"{project_folder}/{file_name}.parquet")
    df.to_parquet(file_path, engine='pyarrow', index=False)
    print(f"--- Saved {file_name} (Source: {source}) ---")

def get_entsoe_data(file_name, source):
    """Generic ENTSO-E fetcher using source from caller."""
    years = range(2020, 2026)
    base_url = "https://www.entsoe.eu/publications/data/power-stats/{year}/{file_name}_{year}.xlsx"
    all_data = []

    for year in years:
        url = base_url.format(year=year, file_name=file_name)
        try:
            headers = {"User-Agent": "Mozilla/5.0"}
            response = requests.get(url, headers=headers, timeout=15)
            if response.status_code == 200:
                # Convert everything to string as requested
                df = pd.read_excel(response.content).astype(str)
                df['data_year'] = str(year)
                all_data.append(df)
                print(f"  [OK] {file_name} {year}")
        except Exception as e:
            print(f"  [Error] {year}: {e}")

    if all_data:
        combined_df = pd.concat(all_data, ignore_index=True)
        save_to_parquet(combined_df, file_name, source)

def get_ember_data(file_name,project_folder, source):
    """Generic Ember fetcher using source from caller."""
    if not EMBER_API_KEY:
        print("API Key missing")
        return

    query_url = (
            f"https://api.ember-energy.org/v1/{file_name}/monthly?"
            f"start_date=2020-01&api_key={EMBER_API_KEY}"
        )
    
    try:
        response = requests.get(query_url, timeout=30)
        if response.status_code == 200:
            df = pd.DataFrame(response.json()['data']).astype(str)
            file_name = file_name.replace("-", "_")
            save_to_parquet(df, file_name, project_folder, source)
    except Exception as e:
        print(f"Ember Error: {e}")
    
    

if __name__ == "__main__":
    # --- 1. Fetch ENTSO-E Data ---
    entsoe_tasks = [
        "monthly_domestic_values",
        "physical_energy_power_flows",
        "net_generation_capacity",
        "inventory_of_generation",
        "inventory_of_transmission"
    ]
    
    #for task in entsoe_tasks:
    #    get_entsoe_data(task, project_folder="entsoe_data", source="ENTSO-E")

    # --- 2. Fetch Ember Data ---
    ember_tasks = [
        "carbon-intensity",
        "electricity-demand",
        "power-sector-emissions",
        "electricity-generation",
        "installed-capacity"
    ]
    
    for task in ember_tasks:
        get_ember_data(task, project_folder="ember_data", source="Ember")