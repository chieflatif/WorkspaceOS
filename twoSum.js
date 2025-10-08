Yeah/**
 * Given an array of integers and a target integer, returns the indices of two numbers
 * that add up to the target. Returns null if no such pair exists.
 *
 * @param {number[]} nums - Array of integers
 * @param {number} target - Target sum
 * @return {number[]|null} - Array containing the two indices, or null if no solution
 */
function twoSum(nums, target) {
    // Edge case: array must have at least 2 elements
    if (!nums || nums.length < 2) {
        return null;
    }

    // Create a hash map to store numbers we've seen and their indices
    const numMap = new Map();

    for (let i = 0; i < nums.length; i++) {
        const complement = target - nums[i];

        // Check if the complement exists in our map
        if (numMap.has(complement)) {
            // Return the indices (complement's index first, current index second)
            return [numMap.get(complement), i];
        }

        // Store the current number and its index
        numMap.set(nums[i], i);
    }

    // No solution found
    return null;
}

// Example usage:
console.log(twoSum([2, 7, 11, 15], 9)); // Output: [0, 1] (2 + 7 = 9)
console.log(twoSum([3, 2, 4], 6)); // Output: [1, 2] (2 + 4 = 6)
console.log(twoSum([3, 3], 6)); // Output: [0, 1] (3 + 3 = 6)
console.log(twoSum([1, 2, 3], 10)); // Output: null (no pair sums to 10)

module.exports = twoSum;
