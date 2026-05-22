# 📚 NumPy Learning Notes
## Phase 1 to Phase 4 - Complete Guide

---

## 🎯 Introduction
**NumPy (Numerical Python)** is a library for numerical computing in Python. It provides fast, efficient operations on arrays and matrices.

---

## 📖 Phase 1: Basics

### 1. Basic Import and Array Creation

```python
import numpy as np

# Basic array creation
ar = np.array([1, 2, 3])
print(ar)  # Output: [1 2 3]
```

### 2. Creating Arrays from Lists

```python
# 1D Array
arr_1d = np.array([1, 2, 3, 4, 5])
print(arr_1d)  # Output: [1 2 3 4 5]

# 2D Array (Matrix)
arr_2d = np.array([[1, 2, 3], [4, 5, 6]])
print(arr_2d)
# Output:
# [[1 2 3]
#  [4 5 6]]
```

### 3. NumPy vs Python Lists

```python
# NumPy performs element-wise operations
np_arr = np.array([1, 2, 3, 4, 5])
print("Numpy multiplication: ", np_arr * 2)
# Output: [ 2  4  6  8 10]

# Python list would repeat the list, not multiply each element
# py_list = [1, 2, 3, 4, 5] * 2 → [1, 2, 3, 4, 5, 1, 2, 3, 4, 5]
```

### 4. Creating Arrays from Scratch

```python
# 1. ZEROS - Create array filled with zeros
zeroes = np.zeros((3, 4))  # 3 rows and 4 columns
# Output:
# [[0. 0. 0. 0.]
#  [0. 0. 0. 0.]
#  [0. 0. 0. 0.]]

# 2. ONES - Create array filled with ones
ones = np.ones((2, 3))  # 2 rows and 3 columns
# Output:
# [[1. 1. 1.]
#  [1. 1. 1.]]

# 3. FULL - Create array filled with specific value
constant = np.full((2, 2), 7)  # 2x2 array with value 7
# Output:
# [[7 7]
#  [7 7]]

# 4. RANDOM - Create array with random values (Most used)
rand = np.random.random((3, 4))  # 3x4 random array (values 0-1)

# 5. ARANGE - Create array with sequence of numbers
sequence = np.arange(0, 10, 2)  # start, stop, step
# Output: [0 2 4 6 8]

# 6. LINSPACE - Create array with evenly spaced numbers
linspace_arr = np.linspace(0, 1, 5)  # start, stop, number of elements
# Output: [0.   0.25 0.5  0.75 1.  ]
# Creates 5 evenly spaced points between 0 and 1
```


### 5. Random Generation Functions

```python
# Random numbers between 0 and 1 (NORMALIZATION)
np.random.rand(10)  # 10 random numbers between 0 and 1

# Random numbers with standard distribution (-3 to 3) (STANDARDIZATION)
np.random.randn(5)  # 5 random numbers from standard normal distribution

# Random integers in range
np.random.randint(10, 20, 9)  # 9 random integers between 10 and 20
# Alternative: np.random.randint(0, 10, (3, 4)) for 3x4 array
```

### 6. Vectors, Matrices, and Tensors

```python
# VECTOR - 1D Array (Single row/column)
vector = np.array([1, 2, 3])
# Shape: (3,)

# MATRIX - 2D Array (Rows and Columns)
matrix = np.array([[1, 2, 3], [4, 5, 6]])  # 2D array always called matrix
# Shape: (2, 3)

# TENSOR - 3D or Higher dimensional array
tensor = np.array([[[1, 2], [3, 4]],
                   [[5, 6], [7, 8]]])
# Shape: (2, 2, 2)
```

### 7. Array Properties

```python
arr = np.array([[1, 2, 3],
                [4, 5, 6]])

print("shape: ", arr.shape)  # (2, 3) - 2 rows and 3 columns   
print("size: ", arr.size)   # 6 - total number of elements in the array
print("ndim: ", arr.ndim)   # 2 - number of dimensions
print("dtype: ", arr.dtype) # int64 - data type of the elements in the array
```

### 8. Array Mathematical Operations

```python
arr = np.array([[1, 2, 3],
                [4, 5, 6], 
                [7, 8, 9]])

# Basic operations
print("array minimum: ", arr.min())     # 1
print("array maximum: ", arr.max())     # 9
print("array sum: ", arr.sum())         # 45
print("mean: ", arr.mean())             # 5.0

# Operations along specific axis
print("sum along axis 0 column sum : ", np.sum(arr, axis=0))  # [12 15 18]
print("sum along axis 1 row sum  : ", np.sum(arr, axis=1))     # [6 15 24]
```

**Axis Explanation:**
- `axis=0`: Operations  (vertical) (upper se neeche )
- `axis=1`: Operations (horizontal) (left se right )

### 9. Array Reshaping

```python
arr = np.arange(12)  # Creates [0, 1, 2, ..., 11]
print("original array: ", arr)

# RESHAPE - Change dimensions without changing data
reshape_arr = arr.reshape((3, 4))  # reshape to 3 rows and 4 columns
print("reshaped array: ", reshape_arr)

# FLATTEN - Convert multidimensional array to 1D (Returns COPY)
flatten_arr = reshape_arr.flatten()  # flatten to 1d array
print("flattened array: ", flatten_arr)
# Important: Returns a copy, changes to flatten_arr won't affect reshape_arr

# RAVEL - Similar to flatten but returns VIEW if possible (Returns VIEW or COPY)
ravel_arr = reshape_arr.ravel()
print("raveled array: ", ravel_arr)
# Returns a view of original array if possible, otherwise a copy

# TRANSPOSE - Flip rows and columns
transpose_arr = reshape_arr.T  # or reshape_arr.transpose()
print("transposed array: ", transpose_arr)
# (3, 4) becomes (4, 3)
```

---

## 🔧 Phase 2: Operations

### 9. Slicing on 1D Arrays

```python
arr = np.arange(1, 11)  # [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

# Basic slicing (start:stop)
print("Basic Slicing ", arr[2:7])  # [3 4 5 6 7] (stop index excluded)

# Slicing with step (start:stop:step)
print("Slicing with step ", arr[1:9:2])  # [2 4 6 8] (every 2nd element)

# Slicing with negative indices
print("Slicing with negative index ", arr[-5:-1])  # [6 7 8 9]
```

### 10. Slicing on 2D Arrays

```python
arr_2d = np.array([[1, 2, 3],
                   [4, 5, 6],
                   [7, 8, 9]])

# Specific element (row, column)
print("Specific element ", arr_2d[1][2])  # 6 (row 1, column 2)
# Alternative: arr_2d[1, 2] also works

# Entire row
print("Entire row ", arr_2d[0])  # [1 2 3] (first row)

# Entire column (: means all rows)
print("Entire column ", arr_2d[:, 1])  # [2 5 8] (second column, all rows)
```

### 11. Sorting

```python
unsorted_arr = np.array([3, 1, 4, 1, 5, 9, 2, 6, 5, 3])

print("sorted array ", np.sort(unsorted_arr))
# Output: [1 1 2 3 3 4 5 5 6 9]
# Note: np.sort() returns a sorted copy, doesn't modify original
```

### 12. Filtering with Boolean Conditions

```python
numb = np.array([1, 2, 3, 4, 5, 6, 7, 8, 9, 10])

# Filter even numbers
even_arr = numb[numb % 2 == 0]
print("Filtered even array ", even_arr)  # [2 4 6 8 10]

# Filter odd numbers
odd_arr = numb[numb % 2 != 0]
print("Filtered odd array ", odd_arr)  # [1 3 5 7 9]
```

### 13. Filtering with Masks

```python
numb = np.array([1, 2, 3, 4, 5, 6, 7, 8, 9, 10])

# Create boolean mask
mask = numb > 5
print("Mask for numbers greater than 5 ", mask)  # [False False False False False True True True True True]

# Apply mask to filter
print("Numbers greater than 5: ", numb[mask])  # [6 7 8 9 10]
```

### 14. Fancy Indexing vs np.where()

```python
numb = np.array([1, 2, 3, 4, 5, 6, 7, 8, 9, 10])

# Fancy Indexing - Select specific indices
indices = [0, 2, 4]
print("Fancy indexing with indices ", numb[indices])  # [1 3 5]

# np.where() - Find indices where condition is true
wh_result = np.where(numb > 5)
print("NP WHERE result ", wh_result)  # (array([5, 6, 7, 8, 9]),)

# np.where() with conditional replacement
condition_arr = np.where(numb > 5, numb*4, numb)
print("Condition array ", condition_arr)  # [1 2 3 4 5 24 28 32 36 40]

# np.where() for string replacement
condition_arr_2 = np.where(numb % 2 == 0, "Even", "Odd")
print("Condition array 2 ", condition_arr_2)  # ['Odd' 'Even' 'Odd' 'Even' 'Odd' 'Even' 'Odd' 'Even' 'Odd' 'Even']
```

### 16. Adding and Removing Data

```python
# Array Concatenation
arr1 = np.array([1, 2, 3])
arr2 = np.array([4, 5, 6])
concat_arr = np.concatenate((arr1, arr2))
print("Concatenated array ", concat_arr)  # [1 2 3 4 5 6]

# Array Compatibility Check
a = np.array([1, 2, 3])
b = np.array([4, 5, 6, 10])
cc = np.array([7, 8, 9])

print("Compatibility check ", a.shape == b.shape)  # False
print("Compatibility check ", a.shape == cc.shape)  # True
```

### 17. Adding Rows and Columns

```python
original = np.array([[1, 2], [3, 4]])

# Add new row (vertical stack)
new_row = np.array([5, 6])
with_new_row = np.vstack((original, new_row))
print("Array with new row ", with_new_row)
# Output:
# [[1 2]
#  [3 4]
#  [5 6]]

# Add new column (horizontal stack)
new_col = np.array([[7], [8]])
with_new_col = np.hstack((original, new_col))
print("Array with new column ", with_new_col)
# Output:
# [[1 2 7]
#  [3 4 8]]
```

### 18. Deleting Elements

```python
arr1 = np.array([1, 2, 3, 4, 5])
deleted = np.delete(arr1, 2)  # Delete element at index 2
print("Array after deletion ", deleted)  # [1 2 4 5]
```

---

## 🚀 Phase 3: Advanced Operations with Real-World Examples

### 19. Working with Multi-Dimensional Data

```python
# Real-world example: Zomato Sales Data
# Data Structure: [restaurant_id, 2021, 2022, 2023, 2024]
sales_data = np.array([
    [1, 150000, 180000, 220000, 250000],  # Restaurant 1
    [2, 120000, 140000, 160000, 190000],  # Restaurant 2
    [3, 200000, 230000, 260000, 300000],  # Restaurant 3
    [4, 180000, 270000, 240000, 280000],  # Restaurant 4
    [5, 160000, 185000, 205000, 230000]   # Restaurant 5
])

print("Sales data shape: ", sales_data.shape)  # (5, 5)

# Get first 3 rows
print("First 3 restaurants: \n", sales_data[0:3]) # [:3]

# Get all rows, sales columns only (exclude restaurant ID)
print("Sales data only: \n", sales_data[:, 1:])
```

### 20. Aggregation Operations with Axis

```python
# Total sales per year (axis=0)
yearly_total = np.sum(sales_data[:, 1:], axis=0)
print("Total sales per year: \n", yearly_total)
# Output: [810000, 905000, 885000, 1050000]

# Total sales per restaurant ( axis=1)
restaurant_total = np.sum(sales_data[:, 1:], axis=1)
print("Total sales per restaurant: \n", restaurant_total)
# Output: [820000, 610000, 990000, 970000, 785000]

# Overall total sales
print("Overall sales: \n", np.sum(sales_data[:, 1:]))
# Output: 4175000

# Minimum sales per restaurant (min along axis=1)
print("Minimum sales per restaurant: \n", np.min(sales_data[:, 1:], axis=1))

# Maximum sales per restaurant (max along axis=1)
print("Maximum sales per restaurant: \n", np.max(sales_data[:, 1:], axis=1))

# Average sales per year (average along axis=0)
print("Average sales per year: \n", np.average(sales_data[:, 1:], axis=0))

# Average sales per restaurant (mean along axis=1)
print("Average sales per restaurant: \n", np.mean(sales_data[:, 1:], axis=1))
```

**Axis Recap:**
- `axis=0`: Operations along rows (vertically) - gets result per column
- `axis=1`: Operations along columns (horizontally) - gets result per row

### 21. Cumulative Operations

```python
# Cumulative sum across years
cumsum = np.cumsum(sales_data[:, 1:], axis=1)
print("Cumulative sales: \n", cumsum)
# Shows running total for each restaurant year by year
# Example for Restaurant 1: [150000, 330000, 550000, 800000]
```

### 22. Visualization with Matplotlib

```python
import matplotlib.pyplot as plt

# Plot average cumulative sales across all restaurants
plt.figure(figsize=(10, 6))
plt.plot(np.mean(cumsum, axis=0))
plt.title("Average Cumulative Sales Across All Restaurants")
plt.xlabel("Years")
plt.ylabel("Sales")
plt.grid(True)
plt.show()
```

---

## Phase 4: Vectorized and File Operations

### 23. Vector Math and Element-wise Operations

```python
vector1 = np.array([1, 2, 3, 4, 5])
vector2 = np.array([6, 7, 8, 9, 10])

print("ADDITION: ", vector1 + vector2)
print("SUBTRACTION: ", vector2 - vector1)
print("MULTIPLICATION: ", vector1 * vector2)
print("SCALAR MULTIPLICATION: ", (vector1 * vector2) * 4)
print("DOT PRODUCT: ", np.dot(vector1, vector2))
```

### 24. Vectorized String Operations

```python
restro_type = np.array(['birayni', 'chinese', 'pizza', 'buger', 'cafe'])
vectorized_arr = np.vectorize(str.upper) # koi bhi python function haa sakta in place of str.upper as per need
print("VECTORIZED UPPER: ", vectorized_arr(restro_type))
```

### 25. Saving and Loading NumPy Arrays

```python
arr1 = np.array([[1, 2, 3], [4, 5, 6]])
arr2 = np.random.rand(3, 3)
arr3 = np.zeros((4, 4))

np.save('arr1.npy', arr1)
np.save('arr2.npy', arr2)
np.save('arr3.npy', arr3)

loaded_arr1 = np.load('arr1.npy')
print(loaded_arr1)
```

### 26. Image Handling and Dark Mode

```python
logo = np.load('numpy-logo.npy')
plt.figure(figsize=(10, 6))
plt.imshow(logo)
plt.title('NUMPY LOGO')
plt.grid(False)

# Dark mode by inverting the image values
darkmode_logo = 1 - logo
plt.figure(figsize=(10, 6))
plt.imshow(darkmode_logo)
plt.title('NUMPY LOGO - DARK MODE')
plt.grid(False)
```

---

## 📋 Quick Reference

### Array Creation:
- `np.array([...])` - Create from list
- `np.zeros((rows, cols))` - Array of zeros
- `np.ones((rows, cols))` - Array of ones
- `np.full((rows, cols), val)` - Array filled with value
- `np.random.random((r, c))` - Random array (0-1)
- `np.arange(start, stop, step)` - Sequence array
- `np.random.rand(n)` - Random floats (0-1)
- `np.random.randn(n)` - Standard normal distribution
- `np.random.randint(low, high, size)` - Random integers

### Properties:
- `arr.shape` - Dimensions (rows, columns)
- `arr.size` - Total elements
- `arr.ndim` - Number of dimensions
- `arr.dtype` - Data type

### Reshaping:
- `arr.reshape((r, c))` - Change shape
- `arr.flatten()` - To 1D (returns copy)
- `arr.ravel()` - To 1D (returns view if possible)
- `arr.T` - Transpose

### Operations:
- `np.sort(arr)` - Sort array
- `arr[condition]` - Boolean filtering
- `arr[mask]` - Mask-based filtering
- `arr[indices]` - Fancy indexing
- `np.where(condition, x, y)` - Conditional selection/replacement
- `np.concatenate((arr1, arr2))` - Concatenate arrays
- `np.vstack((arr1, arr2))` - Stack vertically (add rows)
- `np.hstack((arr1, arr2))` - Stack horizontally (add columns)
- `np.delete(arr, index)` - Delete element at index
- `np.vectorize(function)(arr)` - Vectorized function application
- `np.save('file.npy', arr)` - Save array to file
- `np.load('file.npy')` - Load array from file

### Statistical Operations:
- `np.sum(arr, axis)` - Sum along axis
- `np.min(arr, axis)` - Minimum along axis
- `np.max(arr, axis)` - Maximum along axis
- `np.mean(arr, axis)` - Mean along axis
- `np.average(arr, axis)` - Average along axis
- `np.cumsum(arr, axis)` - Cumulative sum along axis

---

## 🎯 Key Concepts

1. **Element-wise operations**: NumPy operations work on each element
2. **Broadcasting**: Arrays with different shapes can be operated together
3. **Copy vs View**: `flatten()` returns copy, `ravel()` may return view
4. **Indexing**: 0-based indexing, supports negative indices
5. **Slicing**: Stop index is excluded (like Python lists)
6. **Boolean Filtering**: Use conditions to filter array elements
7. **Masks**: Boolean arrays used for advanced filtering
8. **Fancy Indexing**: Select multiple elements using index arrays
9. **np.where()**: Find indices OR conditional element replacement
10. **Array Compatibility**: Check shapes before operations
11. **Stacking**: `vstack` for rows, `hstack` for columns
12. **Axis Operations**: `axis=0` operates vertically, `axis=1` operates horizontally
13. **Cumulative Operations**: Build running totals with `cumsum`
14. **Real-world Data**: Working with structured business data (sales, metrics, etc.)

---

## 📈 Learning Progression

✅ **Phase 1**: Array basics, creation methods, properties, mathematical operations, reshaping, random generation
✅ **Phase 2**: Slicing operations, sorting, filtering, boolean masks, fancy indexing, np.where(), array manipulation
✅ **Phase 3**: Advanced operations with real-world data, aggregation operations, axis operations, cumulative functions, visualization
✅ **Phase 4**: Vector math, vectorized string operations, save/load, image handling, file operations

### Next Topics to Explore:
- Array arithmetic and mathematical operations
- Broadcasting rules
- Statistical functions (std, var, median, etc.)
- Linear algebra operations
- File I/O with NumPy
- Advanced array manipulation

---

## 💡 Practice Tips

1. Always check array shape before operations with `arr.shape`
2. Use `arr.dtype` to understand data types
3. Remember: slicing doesn't include stop index
4. Use negative indices to access from the end
5. Explore `np.random` for generating test data
6. Use `reshape` to understand array structure
7. Remember `flatten()` vs `ravel()` difference
8. Practice boolean filtering with different conditions
9. Use masks for complex filtering operations
10. `np.where()` can return indices OR replace values conditionally
11. Check array compatibility with `arr1.shape == arr2.shape` before operations
12. Use `vstack` for adding rows, `hstack` for adding columns
13. `np.concatenate()` works along existing axes
14. Fancy indexing with `arr[[indices]]` for non-contiguous selection

---

9. **np.where()**: Find indices OR conditional element replacement
10. **Array Compatibility**: Check shapes before operations
11. **Stacking**: `vstack` for rows, `hstack` for columns
12. **Axis Operations**: `axis=0` operates vertically, `axis=1` operates horizontally
13. **Cumulative Operations**: Build running totals with `cumsum`
14. **Real-world Data**: Working with structured business data (sales, metrics, etc.)
15. **Vectorized Operations**: Use `np.vectorize()` for element-wise functions on arrays
16. **File I/O**: Save arrays with `np.save()` and load them with `np.load()`
17. **Image Handling**: Display arrays as images and invert values for dark mode