# 🎯 PANDAS - Complete Notes in Hinglish

> **Pandas** = Python Data Analysis Library | Powerful data manipulation aur cleaning ke liye

---

## 📌 **Introduction to Pandas**

Pandas ek **powerful data manipulation library** hai jo Python mein use hota hai. Ismein 2 main structures hote hain:

1. **📊 Series** - 1D data (single column jaisa)
2. **📈 DataFrame** - 2D data (table/spreadsheet jaisa)

---

## 🔹 **SECTION 1: SERIES 📈**

### **Kya Hota Hai Series? 🤔**

> **Series** = ek **1-dimensional (1D) labeled array** jo kisi bhi prakar ka data hold kar sakta hai (numbers, strings, objects, etc.)

**💡 Key Point:** Series ko **index** (label) ke saath data ko organize karte ho. Agar explicit index nahi doge to default 0,1,2,3... use hota hai.

```
Index (Label)  |  Value
    a         |   10
    b         |   20
    c         |   30
```

---

### **✏️ Series Banane Ke Tarike:**

#### **1️⃣ List se Series**
```python
my_list = [10, 20, 30]

# 🔴 Default index ke saath
series_by_list = pd.Series(my_list)
# Output:
# 0    10
# 1    20
# 2    30

# 🟢 Custom index ke saath
labels = ['a', 'b', 'c']
series_with_index = pd.Series(my_list, index=labels)
# Output:
# a    10
# b    20
# c    30
```

#### **2️⃣ NumPy Array se Series**
```python
arr = np.array([12, 23, 45])

# 🔵 NumPy array ko easily Series mein convert
series_arr = pd.Series(arr)
```

#### **3️⃣ Dictionary se Series** ⭐ **MOST IMPORTANT**
```python
d = {1: 22, 2: 33, 3: 44}

# 🟡 Dictionary ke keys automatically index ban jaate hain!
series_dict = pd.Series(d)
# Output:
# 1    22
# 2    33
# 3    44
```

**💡 Pro Tip:** Dictionary se Series banate waqt index specify karne ki zarurat nahi hoti kyunki dictionary keys hi index ka kaam karte hain.

---

## 🔹 **SECTION 2: DATAFRAMES 📊**

### **Kya Hote Hain DataFrames? 🤔**

> **DataFrame** = **jab multiple Series ko combine karte ho to DataFrame banta hai**

Basically, DataFrame ek **2-dimensional (2D) table** hota hai jo:
- **Rows** ke through data points represent karte hain
- **Columns** ke through features/attributes represent karte hain

```
     Name    Age    City        Salary
0    John    28     New York    65000
1    Anna    34     Paris       70000
2    Peter   29     Berlin      62000
3    Linda   42     London      85000
```

---

### **✏️ DataFrame Banane Ke Tarike:**

#### **1️⃣ Dictionary se DataFrame**
```python
data = {
    "Name": ['John', 'Anne', 'Peter', 'Linda'],
    'Age': [28, 34, 29, 42],
    'City': ['New York', 'Paris', 'Berlin', 'London'],
    'Salary': [65000, 70000, 62000, 85000]
}

# 🔴 Keys automatically columns, Values automatically rows
df = pd.DataFrame(data)
```

#### **2️⃣ List + Column Names se DataFrame**
```python
data_list = [
    ['John', 28, 'New York', 65000],
    ['Anna', 34, 'Paris', 70000],
    ['Peter', 29, 'Berlin', 62000],
    ['Linda', 42, 'London', 85000]
]

col = ["Name", "Age", "City", "Salary"]

# 🔵 Column names explicitly specify karte ho
df = pd.DataFrame(data_list, columns=col)
```

---

## 🔹 **SECTION 3: DataFrame Me Selection & Operations 🎯**

### **1️⃣ Single Column Select Karna**
```python
# 🔴 Ek hi column lena
df["Name"]
# Output: Complete 'Name' column as Series
```

### **2️⃣ Multiple Columns Select Karna**
```python
# 🔵 Multiple columns lene ke liye double brackets
df[["Age", "City"]]
# Output: 2 columns wala DataFrame
```

> **⚠️ IMPORTANT:** DataFrame mein column names use hote hain, index numbers (0,1,2,3) nahi!

---

### **3️⃣ Naya Column Add Karna** ✅
```python
# 🟢 Ek nayka column assign karte ho
df["Designation"] = ["teacher", "engineer", "doctor", "actor"]

df
# Ab ek nayka Designation column add ho gaya!
```

---

### **4️⃣ Column Remove Karna** 🗑️

#### **Option A: Without inplace (Temporary) 🟡**
```python
# ❌ Temporary gayab, original unchanged
df.drop("Designation", axis=1)
# axis=1 ka matlab:  (left to right)

# Output: Sirf print mein nahi dikhayi dega
# Original df unchanged rahega
```

#### **Option B: With inplace (Permanent)** ⚡ **IMPORTANT**
```python
# ✅ PERMANENTLY original dataset se remove
df.drop("Designation", axis=1, inplace=True)
# inplace=True = Change main dataset mein apply karo
```

#### **Multiple Columns Remove Karna:**
```python
# 🔴 List deke multiple columns remove
df.drop(["City", "Salary"], axis=1)
```

#### **Rows Remove Karna:**
```python
# 🔵 Row index 1 ko remove karo
df.drop(1, axis=0)  
# axis=0 = rows (top to bottom)
# axis=1 = columns (left to right)
```

---

### **5️⃣ Rows Select Karna** 👇

#### **Single Row Select**
```python
# 🟡 Row index 0 ka complete data
df.loc[0]
# Output: Series ke roop mein
```

#### **Multiple Rows Select**
```python
# 🟢 Rows 0 aur 1 ke data (double brackets)
df.loc[[0, 1]]
# Output: DataFrame ke roop mein
```

---

### **6️⃣ Specific Rows + Columns (Subset) Select Karna** 🎯
```python
# 🔵 Pehle rows select karo, phir columns
df.loc[[0, 1]][["City", "Salary"]]
# Output: Rows 0,1 ka City aur Salary columns

df.loc[[2, 3]][["Name", "Age"]]
# Output: Rows 2,3 ka Name aur Age columns
```

---

### **7️⃣ Conditional Selection (Filter) 🔍**

#### **Single Condition**
```python
# 🔴 Age > 30 condition satisfy karne wale rows
df[df["Age"] > 30]

# Output:
#    Name Age    City   Salary
# 1  Anna  34   Paris   70000
# 3  Linda 42   London  85000
```

#### **Multiple Conditions** (Zaruri hain Parenthesis) ⚠️
```python
# 🔵 Dono conditions satisfy karne wale rows
df[(df["Age"] > 30) & (df["City"] == "Paris")]

# 🔑 RULES:
# & = AND operator (both conditions true)
# | = OR operator (any one condition true)
# ⚠️ Each condition ke liye alag parenthesis ()
```

---

## 🔹 **SECTION 4: MISSING DATA 🚨**

### **Kya Hote Hain Missing Values? 🤔**

> **Missing Data** = DataFrame mein kuch cells empty hote hain jinhe **NaN** (Not a Number) bolte hain

```python
# 🔴 Missing values wala DataFrame
data = {
    'A': [1, 2, np.nan, 4, 5],    # A column mein missing value
    'B': [1, 2, 3, 4, 5],          # Complete data
    'C': [1, 2, 3, np.nan, np.nan], # C column mein 2 missing values
    'D': [1, np.nan, np.nan, np.nan, 5]  # D column mein 3 missing values
}

df = pd.DataFrame(data)
```

---

### **1️⃣ Missing Data Find Karna** 🔍

#### **isna() - Check missing values**
```python
# 🔴 Har cell ke liye True/False return karega
df.isna()

# Output: DataFrame jo bataega ki kaunsi jagah NaN hai
#    A      B      C      D
# 0  False  False  False  False
# 1  False  False  False  True
# 2  True   False  False  True
# 3  False  False  True   True
# 4  False  False  True   False
```

#### **isna().sum() - Count missing values**
```python
# 🔵 Har column mein kitne missing values hain
df.isna().sum()

# Output:
# A    1  (1 NaN value)
# B    0  (0 NaN values)
# C    2  (2 NaN values)
# D    3  (3 NaN values)

# 💡 Matlab: A column mein 1 NaN, B mein 0, C mein 2, D mein 3
```

#### **isna().any() - Check if any missing exists**
```python
# 🟢 Har column mein koi bhi NaN hai ya nahi
df.isna().any()

# Output:
# A    True    (haan, 1 missing value hai)
# B    False   (nahi, koi missing nahi)
# C    True    (haan, 2 missing values hain)
# D    True    (haan, 3 missing values hain)
```

---

### **2️⃣ Missing Data Remove Karna** 🗑️

#### **dropna() - Remove rows with missing values**
```python
# 🔴 Temporary removal (original unchanged)
df.dropna()

# Output: Sirf complete rows dega (jo columns mein bhi NaN nahi hain)
# 💡 Matlab: Rows 0 hi rahega kyunki baki sab mein kahi na kahi NaN hai

# ✅ Permanent removal
df.dropna(inplace=True)
# Ab original dataset se hi remove ho gaya
```

#### **dropna(thresh=n) - Minimum valid values threshold**
```python
# 🔵 Sirf un rows ko rakhna jo atleast n non-null values hain
df.dropna(thresh=3)

# 💡 Example: 4 columns hain, thresh=3 matlab:
# - Agar 2 values missing hain (2 complete) = remove ❌
# - Agar 1 value missing hai (3 complete) = keep ✅
# - Agar 0 values missing hain (4 complete) = keep ✅
```

---

### **3️⃣ Missing Data Fill Karna** 📝

#### **fillna(value) - Fill with specific value**
```python
# 🔴 Temporary: Sab NaN ko 0 se replace
df.fillna(0)

# Output: Har NaN ki jagah 0 aa jaayega
# ✅ Permanent: inplace ke saath
df.fillna(0, inplace=True)
```

#### **fillna(dict) - Different value for each column**
```python
# 🔵 Har column ke liye alag value
val = {
    'A': 0,      # A column ke NaN ko 0 se fill
    'B': 100,    # B column ke NaN ko 100 se fill
    'C': 300,    # C column ke NaN ko 300 se fill
    'D': 500     # D column ke NaN ko 500 se fill
}

df.fillna(value=val, inplace=True)
```

#### **fillna(df.mean()) - Fill with mean/average**
```python
# 🟢 Har column ke NaN ko us column ka average deke fill
df.fillna(df.mean())

# 💡 Example: 
# A column ka avg = (1+2+4+5)/4 = 3, to A ke NaN ko 3 assign
# C column ka avg = (1+2+3)/3 = 2, to C ke NaNs ko 2 assign
```

---

## 🔹 **SECTION 6: GROUP BY & AGGREGATION 📊**

### **Group By Kya Hota Hai?** 🤔

> **Group By** = Data ko categories ke hisaab se divide karke same category ke liye calculations karte ho

```python
# 🔴 Sample data
data = {
    'Category': ['A', 'B', 'A', 'B', 'A', 'B'],
    'Sales': [100, 200, 150, 250, 120, 180]
}
df = pd.DataFrame(data)
```

#### **1️⃣ Single Column Group By**
```python
# 🔴 Category wise total sales
df.groupby('Category')['Sales'].sum()

# Output:
# Category
# A    370    (100+150+120)
# B    630    (200+250+180)
```

#### **2️⃣ Multiple Column Group By**
```python
# 🔵 Category aur Store dono ke hisaab se
df.groupby(['Category', 'Store'])['Sales'].sum()

# Multiple grouping ke basis par aggregate
```

---

### **Aggregation Functions** ⭐

```python
# 🔴 Single aggregation
df['Sales'].mean()  # Average

# 🔵 Multiple aggregations ek saath
df['Sales'].agg(['mean', 'median', 'sum', 'count', 'min', 'max', 'std'])

# Output:
# mean      205.0
# median    175.0
# sum       1000
# count        5
# min         100
# max         250
# std       70.71
```

#### **Common Aggregation Functions:**
```python
.sum()       # 🔴 Total
.mean()      # 🔵 Average
.median()    # 🟡 Middle value
.count()     # 🟢 Count
.min()       # Minimum
.max()       # Maximum
.std()       # Standard deviation
.var()       # Variance
.describe()  # Sab stats ek saath
```

---

## 🔹 **SECTION 7: PIVOT TABLE & CROSS TABLE 🔄**

### **Pivot Table Kya Hota Hai?** 🤔

> **Pivot Table** = Data ko rows aur columns mein organize karke summarize karte ho (Excel pivot table jaisa!)

```python
# 🔴 Sample: Sales data by Region and Product
pd.pivot_table(df, 
               values='Sales',        # Aggregate kaunsa column
               index='Region',        # Rows mein
               columns='Product')     # Columns mein
```

#### **Output Format:**
```
Product     A     B     C     D
Region
East      250   180   320   150
North     200   290   180   220
South     150   200   250   300
West      280   170   190   280
```

#### **Different Aggregation Functions**

**🔴 Default (Mean):**
```python
pd.pivot_table(df, values='Sales', index='Region', columns='Product')
# By default mean calculate hota hai
```

**🔵 Sum:**
```python
pd.pivot_table(df, values='Sales', index='Region', columns='Product', aggfunc='sum')
```

**🟡 Median:**
```python
pd.pivot_table(df, values='Sales', index='Region', columns='Product', aggfunc='median')
```

**🟢 Count:**
```python
pd.pivot_table(df, values='Sales', index='Region', columns='Product', aggfunc='count')
```

#### **Multiple Values Aggregate**
```python
# 🔴 Sales aur Units dono ko summarize
pd.pivot_table(df, 
               values=['Sales', 'Units'], 
               index='Region', 
               columns='Product')
```

---

### **Cross Table (Crosstab)** 🔀

```python
# 🔴 Frequency/counting table
pd.crosstab(df['Region'], df['Product'])

# Output: Har Region-Product combination mein count
#         A   B   C   D
# Region
# East    3   2   4   1
# North   2   3   3   2
# South   1   2   2   3
# West    4   1   2   2
```

**💡 Farak:**
- **Pivot Table** = Aggregate values (sum, mean, etc.)
- **Crosstab** = Count/frequency table

---

## 🔹 **SECTION 8: BASIC OPERATIONS ON DATAFRAMES 🛠️**

### **1️⃣ DataFrame Information**

```python
# 🔴 DataFrame shape (rows, columns)
df.shape  # Output: (5, 3)

# 🔵 Column names
df.columns  # Output: Index(['A', 'B', 'C'], dtype='object')

# 🟡 Data types aur non-null count
df.info()
# Output:
# Column  Non-Null Count  Dtype
# A       5               int64
# B       5               int64
# C       5               int64

# 🟢 Statistical summary
df.describe()
# Mean, std, min, 25%, 50%, 75%, max
```

---

### **2️⃣ Arithmetic Operations**

```python
# 🔴 Column ke saath arithmetic
df1['A'] + 20           # Har element mein 20 add
df1['A'] * 2            # Har element ko 2 se multiply
df1['A'] ** 2           # Square

# 🔵 Columns ke beech operations
df1['A'] + df1['B']     # Column A + Column B
```

---

### **3️⃣ Apply & Lambda Functions** ⭐

#### **Lambda Function**
```python
# 🔴 Simple lambda (ek line function)
df1['D'] = df1['B'].apply(lambda x: x**2)

# 🔵 Condition ke saath
df1['E'] = df1['A'].apply(lambda x: 'High' if x > 3 else 'Low')

# 🟡 Multiple operations
df1['F'] = df1['A'].apply(lambda x: x + 100 * x)
```

#### **Regular Function**
```python
# 🔴 Function define karke apply
def cube(x):
    return x**3

df1['B'] = df1['B'].apply(cube)

# 🔵 Complex operations
def categorize(x):
    if x < 100:
        return 'Low'
    elif x < 500:
        return 'Medium'
    else:
        return 'High'

df1['Category'] = df1['A'].apply(categorize)
```

---

## 📊 **PROJECTS IN FOLDER** 🚀

### **🔹 PROJECT 1: COUNTRIES ANALYSIS** 🌍
**File:** `COUNTRIES PRO/countires.ipynb`
- Country data analysis
- Population, area, GDP analysis
- Regional comparisons
- Data filtering aur sorting

### **🔹 PROJECT 2: FEATURE EXTRACTION** 🎬
**File:** `Feature_extraction_prject_1/FeatureExtraction.ipynb`
- Anime dataset ka analysis
- Feature extraction techniques
- Data cleaning aur preprocessing
- Pattern recognition

### **🔹 PROJECT 3: MOVIES ANALYSIS** 🎥
**File:** `MOVIES PRO/movies.ipynb`
- Movie data analysis
- Ratings aur reviews
- Genre classification
- Release date analysis

### **🔹 PROJECT 4: CSV FILE READING** 📁
**File:** `READ CSV PRO/readfile.ipynb`
- Multiple CSV files read karna
- Stock data analysis (stock_data.csv)
- Different file formats
- Data merging and combining

---

## 🎁 **UPDATED QUICK REFERENCE TABLE** 📋

| **Operation** | **Code** | **Output** |
|-----------|------|----------|
| **Group By Single** | `df.groupby('Col')['Val'].sum()` | Aggregated by group |
| **Group By Multiple** | `df.groupby(['C1','C2'])['Val'].sum()` | Multi-level grouping |
| **Aggregation** | `df['Col'].agg(['mean','sum'])` | Multiple stats |
| **Describe** | `df.describe()` | All statistics |
| **Pivot Table** | `pd.pivot_table(df, values='V', index='I', columns='C')` | Summarized table |
| **Pivot Sum** | `pd.pivot_table(df, values='V', index='I', columns='C', aggfunc='sum')` | Sum pivot |
| **Crosstab** | `pd.crosstab(df['C1'], df['C2'])` | Frequency table |
| **Shape** | `df.shape` | (rows, columns) |
| **Columns** | `df.columns` | Column list |
| **Info** | `df.info()` | Data types & non-null |
| **Arithmetic** | `df['A'] + 20` | Element-wise operation |
| **Lambda** | `df['A'].apply(lambda x: x**2)` | Custom operation |
| **Function Apply** | `df['A'].apply(func)` | Apply custom function |

---

## 🔑 **UPDATED TERMINOLOGY TABLE** 📚

| **Term** | **Matlab** | **Example** |
|------|--------|---------|
| **Group By** | Categories ke hisaab se organize | Region-wise sales |
| **Aggregation** | Multiple values ko ek mein combine | sum, mean, count |
| **Pivot Table** | Rows/Columns mein data organize | Sales by Region & Product |
| **Crosstab** | Frequency counting table | Count by categories |
| **Lambda** | Ek line anonymous function | `lambda x: x**2` |
| **Apply** | Function har element par laga | Custom transformation |
| **Shape** | DataFrame ke dimensions | (5, 3) = 5 rows, 3 cols |
| **Describe** | Statistical summary | mean, std, min, max |
| **Info** | Data types aur info | Column names, types |
| **aggfunc** | Aggregation function | 'sum', 'mean', 'count' |

---



### **Axis Parameter Confusion - SOLVED! ⚡**

**Problem:** axis=0 to axis=1 confusing lagta hai!

**Solution:** 3 Simple Tricks:

#### **Trick 1: Shape Formula** ⭐ *Best & Universal*
```
DataFrame.shape = (rows, columns)
                   axis0  axis1

axis=0 = ROWS dimension = vertical stacking (↓ downward)
axis=1 = COLUMNS dimension = horizontal stacking (→ rightward)
```

#### **Trick 2: Direction Visual**
```
axis=0: | (vertical line) = Downward ↓
axis=1: — (horizontal line) = Rightward →
```

#### **Trick 3: Movement Rule**
```
axis=0: Niche stack (↓ downward) = Rows increase
axis=1: Side stack (→ rightward) = Columns increase
```

**Examples:**
```python
# axis=0 (ROWS) → Vertical stacking
pd.concat([df1, df2], axis=0)  # ↓ Rows increase
#  A  B  C
# 0 A0 B0 C0 ← df1
# 1 A1 B1 C1
# 2 A2 B2 C2
# 0 A3 B3 C3 ← df2 (niche)
# 1 A4 B4 C4
# 2 A5 B5 C5

# axis=1 (COLUMNS) → Horizontal stacking
pd.concat([df1, df2], axis=1)  # → Columns increase
#  A  B  C  A  B  C
# 0 A0 B0 C0 A3 B3 C3 ← side by side
# 1 A1 B1 C1 A4 B4 C4
# 2 A2 B2 C2 A5 B5 C5
```

**💪 Forever Formula:** Shape ke numbers = axis numbers!

---

| **Operation** | **Code** | **Output** |
|-----------|------|----------|
| **Select 1 Column** | `df["Name"]` | Series |
| **Select Multiple Cols** | `df[["Name", "Age"]]` | DataFrame |
| **Select 1 Row** | `df.loc[0]` | Series |
| **Select Multiple Rows** | `df.loc[[0,1]]` | DataFrame |
| **Add Column** | `df["New"] = [...]` | New column added |
| **Remove Temp** | `df.drop("Col", axis=1)` | Original unchanged |
| **Remove Perm** | `df.drop("Col", axis=1, inplace=True)` | Changed |
| **Filter Data** | `df[df["Age"] > 30]` | Conditional rows |
| **Find NaN** | `df.isna()` | True/False DataFrame |
| **Count NaN** | `df.isna().sum()` | Count by column |
| **Remove NaN Rows** | `df.dropna()` | Rows without NaN |
| **Fill NaN** | `df.fillna(0)` | Replace NaN with 0 |
| **Merge (Inner)** | `pd.merge(df1, df2, how='inner')` | Common rows only |
| **Merge (Outer)** | `pd.merge(df1, df2, how='outer')` | All rows |
| **Merge (Left)** | `pd.merge(df1, df2, how='left')` | All from left |
| **Merge (Right)** | `pd.merge(df1, df2, how='right')` | All from right |
| **Concat Rows** | `pd.concat([df1, df2])` | Stack rows |
| **Concat Cols** | `pd.concat([df1, df2], axis=1)` | Stack columns |
| **Join (Left)** | `df1.join(df2, how='left')` | Index-based combine |
| **Join (Outer)** | `df1.join(df2, how='outer')` | All indices |

---

## 🔑 **IMPORTANT TERMINOLOGY** 📚

| **Term** | **Matlab** | **Example** |
|------|--------|---------|
| **Index** | Row ka position/label | 0, 1, 2... |
| **axis=0** | Rows (vertical, top to bottom) | `drop(1, axis=0)` |
| **axis=1** | Columns (horizontal, left to right) | `drop("Col", axis=1)` |
| **inplace** | Direct dataset mein change karo | `True/False` |
| **loc[]** | Label-based indexing | `df.loc[0]` |
| **iloc[]** | Position-based indexing | `df.iloc[0]` |
| **NaN** | Missing/No value | `np.nan` |
| **thresh** | Minimum valid values threshold | `dropna(thresh=3)` |
| **Merge** | Common column pe combine | SQL join jaisa |
| **Concat** | Stack/combine side by side | axis parameter se |
| **Join** | Index ke basis par combine | `.join()` method |
| **how** | Join type (inner/outer/left/right) | `how='inner'` |

---

## ⚠️ **COMMON MISTAKES & TIPS** 

1. **Single vs Multiple Selection** 🔴
   - ✅ `df["Name"]` = Single column (Series)
   - ✅ `df[["Name"]]` = Single column (DataFrame - double brackets!)
   - ❌ `df["Name"]["Age"]` = ERROR!

2. **Conditions mein Parenthesis Zaruri** 🔵
   - ✅ `df[(df["Age"] > 30) & (df["City"] == "Paris")]`
   - ❌ `df[df["Age"] > 30 & df["City"] == "Paris"]` (ERROR!)

3. **inplace Parameter** 🟡
   - ✅ Permanent change: `inplace=True`
   - ✅ Original intact: `inplace=False` (default)

4. **NaN vs 0** 🟢
   - NaN = Missing value (not known)
   - 0 = Actual zero value (known)

---

## 💪 **PRACTICE EXAMPLES**

### **Example 1: Missing Data**
```python
# 🔴 DataFrame with missing values
data = {
    "Name": ["Raj", "Priya", "Arjun", None],
    "Math": [85, np.nan, 78, 88],
    "Science": [88, 90, np.nan, 92]
}
df = pd.DataFrame(data)

# Q1: Kitne missing values hain?
print(df.isna().sum())

# Q2: Science mein missing values ko 85 se fill karo
df["Science"].fillna(85, inplace=True)

# Q3: Jo rows complete hain wo show karo
print(df.dropna())
```

### **Example 2: Complete Operations**
```python
# 🔵 Data analysis example
data = {
    "Student": ["Raj", "Priya", "Arjun", "Zoya"],
    "Math": [85, 92, 78, 88],
    "Science": [88, 90, 85, 92],
    "English": [80, 85, 88, 86]
}
df = pd.DataFrame(data)

# 🟢 Math mein 80 se zyada marks
print(df[df["Math"] > 80])

# 🟡 Raj aur Priya ke Science marks
print(df.loc[[0, 1]][["Student", "Science"]])

# 🔴 Average marks column add karo
df["Average"] = (df["Math"] + df["Science"] + df["English"]) / 3
```

---

## � **SECTION 5: MERGING, CONCATENATION & JOINING 🔗**

### **Teeno Options Mein Farak** 🤔

> **Merge** = Common column ke basis par DataFrames combine karte ho (SQL join jaisa)
> **Concatenation** = DataFrames ko simply stack karte ho (rows ya columns ke along)
> **Join** = Index ke basis par DataFrames combine karte ho

---

### **1️⃣ MERGING - pd.merge()** 🔀

#### **Merge Kya Hota Hai?**
```python
# 🔴 2 DataFrames ko ek common column ke basis par combine
employees = pd.DataFrame({
    'employee_id': [1, 2, 3, 4, 5],
    'name': ['John', 'Anna', 'Peter', 'Linda', 'Bob'],
    'department': ['HR', 'IT', 'Finance', 'IT', 'HR']
})

salaries = pd.DataFrame({
    'employee_id': [1, 2, 3, 6, 7],
    'salary': [60000, 80000, 65000, 70000, 90000],
    'bonus': [5000, 10000, 7000, 8000, 12000]
})

# 🟢 Basic merge (common column automatically detect hota hai)
pd.merge(employees, salaries)
```

#### **Merge Types (How Parameter)** ⭐

**🔴 INNER JOIN** (Default)
```python
pd.merge(employees, salaries, on='employee_id', how='inner')

# 💡 Matlab: Sirf wo employees jo salaries table mein bhi hain
# Output: Rows 1, 2, 3 hi aayenge (6, 7 nahi kyunki sirf salaries mein hain)
```

**🔵 OUTER JOIN**
```python
pd.merge(employees, salaries, on='employee_id', how='outer')

# 💡 Matlab: Sab employees + sab salary records
# Output: 1, 2, 3, 4, 5 (employees se) + 6, 7 (salaries se)
# Missing values NaN se fill hongi
```

**🟡 LEFT JOIN**
```python
pd.merge(employees, salaries, on='employee_id', how='left')

# 💡 Matlab: Sab employees + unka salary data (jo match kare)
# Output: 1, 2, 3, 4, 5 (sab employees)
# Employee 4, 5 ke salary NaN hoga
```

**🟢 RIGHT JOIN**
```python
pd.merge(employees, salaries, on='employee_id', how='right')

# 💡 Matlab: Sab salary records + unka employee data (jo match kare)
# Output: 1, 2, 3, 6, 7 (sab salary records)
# Salary 6, 7 ke employee info NaN hoga
```

---

### **2️⃣ CONCATENATION - pd.concat()** 📚

#### **Concat Kya Hota Hai?**
```python
# 🔴 Simple stacking of DataFrames
df1 = pd.DataFrame({
    'A': ['A0', 'A1', 'A2'],
    'B': ['B0', 'B1', 'B2'],
    'C': ['C0', 'C1', 'C2']
})

df2 = pd.DataFrame({
    'A': ['A3', 'A4', 'A5'],
    'B': ['B3', 'B4', 'B5'],
    'C': ['C3', 'C4', 'C5']
})

# 🟢 Default: Rows ke along concatenate (axis=0)
pd.concat([df1, df2])
# Output: df1 ke rows phir df2 ke rows (6 rows total)
```

#### **Concatenation ke Types**

**🔵 Row-wise Concat (axis=0 - Default) ↓ DOWNWARD**
```python
# 🔴 TRICK: axis=0 = ROWS (pehla dimension shape mein)
# axis=0 matlab vertical stacking (↓ downward)
pd.concat([df1, df2])

# 💡 Output: df1 ke rows phir df2 ke rows (6 rows total)
#    A   B   C
# 0  A0  B0  C0
# 1  A1  B1  C1
# 2  A2  B2  C2
# 0  A3  B3  C3    ← niche add hua (rows increase)
# 1  A4  B4  C4
# 2  A5  B5  C5
```

**🟡 Column-wise Concat (axis=1) → RIGHTWARD**
```python
# 🔵 TRICK: axis=1 = COLUMNS (doosra dimension shape mein)
# axis=1 matlab horizontal stacking (→ rightward)
pd.concat([df1, df2], axis=1)

# 💡 Output: df1 aur df2 side by side (columns increase)
#    A   B   C   A   B   C
# 0  A0  B0  C0  A3  B3  C3
# 1  A1  B1  C1  A4  B4  C4    ← side mein add hua
# 2  A2  B2  C2  A5  B5  C5
```

---

### **⭐ AXIS PARAMETER KA UNIVERSAL TRICK** 🧠

> **DataFrame.shape = (rows, columns) = (axis=0, axis=1)**

```
axis=0 = pehla dimension = ROWS = vertical (↓ downward)
axis=1 = doosra dimension = COLUMNS = horizontal (→ rightward)
```

**Visual Way:**
```
axis=0: Vertical Line | (standing) = Downward stacking
axis=1: Horizontal Line — (lying) = Rightward stacking
```

**Remember:** Shape ke numbers = axis numbers!
- Shape ka pehla number (rows) = axis=0
- Shape ka doosra number (columns) = axis=1

---

### **3️⃣ JOINING - df.join()** 🤝

#### **Join Kya Hota Hai?**
```python
# 🔴 Index ke basis par combine karna (not column!)
d1 = pd.DataFrame({
    'name': ['Alice', 'Bob', 'Charlie']
}, index=[1, 2, 3])

d2 = pd.DataFrame({
    'score': [85, 90, 75]
}, index=[2, 3, 4])

# 🟢 Default join (left join by default)
d1.join(d2)
# Index match par combine hota hai
```

#### **Join Types**

**🔵 Default (Left Join - By Default)**
```python
# 🔴 Default join automatically LEFT JOIN hota hai
d1.join(d2)  # be default left join

# 💡 Output: d1 ke sab index + d2 ka matching data
#   name   score
# 1 Alice  NaN
# 2 Bob    90.0
# 3 Charlie 75.0
```

**🟡 Outer Join**
```python
d1.join(d2, how='outer')

# 💡 Sab indices + sab data
#   name    score
# 1 Alice   NaN
# 2 Bob     90.0
# 3 Charlie 75.0
# 4 NaN     85.0
```

**🟢 Left Join**
```python
d1.join(d2, how='left')

# 💡 Matlab: d1 ke sab index + d2 ka data (jo match kare)
# Same as default join
```

---

- **Created:** May 17, 2026
- **Updated v1.0:** May 17, 2026
  
  ✅ **Initial Release:**
  - 4 Comprehensive Sections (Series, DataFrame, Selection, Missing Data)
  - Quick Reference Table with operations
  - Terminology table with examples
  - Common Mistakes section
  - Practice Examples

- **Updated v1.1:** May 17, 2026
  
  ✅ **Added Section 5: Merging, Concatenation & Joining**
  - 🔀 Merging (pd.merge) - 4 join types
  - 📚 Concatenation (pd.concat) - axis parameter
  - 🤝 Joining (df.join) - index-based combining
  - Updated Quick Reference Table (20 operations)
  - Added new terminology entries

- **Updated v1.2:** May 22, 2026 ⭐ **LATEST**
  
  ✅ **NEW: SPECIAL TIPS & TRICKS Section (🧠 Axis Confusion Solved!)**
  - 3 Universal tricks for axis parameter
  - Shape formula (⭐ Best & Forever trick)
  - Direction visual method
  - Movement rule method
  - Universal explanation with visual arrows
  
  ✅ **Enhanced Existing Sections**
  - Concatenation: Better explanation with ↓↑ direction indicators
  - Join section: Added "be default left join" comment
  - Improved code readability and visual formatting

## **Total Coverage (v1.2):**
- **5 Sections** ✅
- **20+ Operations** ✅
- **4 Join Types** ✅
- **3 Axis Tricks** ✅ NEW!
- **50+ Code Examples** ✅
- **Fully Hinglish** ✅

---

**Happy Learning! 🎓 Jab bhi aur updates, main notes mein dal dunga instantly!**
