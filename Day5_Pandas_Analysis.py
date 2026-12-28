import pandas as pd
import matplotlib.pyplot as plt

# Load Superstore dataset
df = pd.read_csv("Sample_Superstore.csv")

# Basic information
print("First 5 rows:")
print(df.head())

print("\nDataset information:")
print(df.info())

print("\nSummary statistics:")
print(df.describe())

# Check missing values
print("\nMissing values:")
print(df.isnull().sum())

# Total records
print("\nTotal records:", len(df))

# Revenue by region
print("\nRevenue by region:")
print(df.groupby("Region")["Sales"].sum())

# Sales histogram
df["Sales"].hist(bins=20)
plt.title("Superstore Sales Distribution")
plt.xlabel("Sales")
plt.ylabel("Frequency")
plt.show()
