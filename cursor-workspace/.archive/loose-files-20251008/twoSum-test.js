const twoSum = require('./twoSum');

// Test cases
const testCases = [
    {
        nums: [2, 7, 11, 15],
        target: 9,
        expected: [0, 1], // 2 + 7 = 9
        description: "Basic case"
    },
    {
        nums: [3, 2, 4],
        target: 6,
        expected: [1, 2], // 2 + 4 = 6
        description: "Non-adjacent indices"
    },
    {
        nums: [3, 3],
        target: 6,
        expected: [0, 1], // 3 + 3 = 6
        description: "Duplicate numbers"
    },
    {
        nums: [1, 2, 3, 4, 5],
        target: 8,
        expected: [2, 4], // 3 + 5 = 8
        description: "Larger array"
    },
    {
        nums: [1, 2, 3],
        target: 10,
        expected: null, // No pair sums to 10
        description: "No solution case"
    },
    {
        nums: [1],
        target: 5,
        expected: null, // Array too small
        description: "Array with single element"
    },
    {
        nums: [],
        target: 5,
        expected: null, // Empty array
        description: "Empty array"
    },
    {
        nums: [0, 4, 3, 0],
        target: 0,
        expected: [0, 3], // 0 + 0 = 0
        description: "Zero values"
    },
    {
        nums: [-1, -2, -3, -4, -5],
        target: -8,
        expected: [2, 4], // -3 + -5 = -8
        description: "Negative numbers"
    }
];

// Run tests
function runTests() {
    console.log("Running Two Sum tests...\n");

    testCases.forEach((testCase, index) => {
        const result = twoSum(testCase.nums, testCase.target);

        // Check if result matches expected (handling array comparison)
        const passed = JSON.stringify(result) === JSON.stringify(testCase.expected);

        console.log(`Test ${index + 1}: ${testCase.description}`);
        console.log(`Input: nums = [${testCase.nums}], target = ${testCase.target}`);
        console.log(`Expected: ${JSON.stringify(testCase.expected)}`);
        console.log(`Got: ${JSON.stringify(result)}`);
        console.log(`Status: ${passed ? '✅ PASS' : '❌ FAIL'}\n`);
    });
}

if (require.main === module) {
    runTests();
}

module.exports = { runTests };
