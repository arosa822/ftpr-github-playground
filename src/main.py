#!/usr/bin/env python3
"""
Mock Application for FTPR Testing
A minimal Python application to support GitLab CI pipeline testing
"""


class Calculator:
    """Simple calculator for demonstration purposes"""

    @staticmethod
    def add(a: int, b: int) -> int:
        """Add two numbers"""
        return a + b

    @staticmethod
    def subtract(a: int, b: int) -> int:
        """Subtract two numbers"""
        return a - b

    @staticmethod
    def multiply(a: int, b: int) -> int:
        """Multiply two numbers"""
        return a * b

    @staticmethod
    def divide(a: int, b: int) -> float:
        """Divide two numbers"""
        if b == 0:
            raise ValueError("Cannot divide by zero")
        return a / b


def main():
    """Main application entry point"""
    print("=" * 50)
    print("Mock Application for FTPR Testing")
    print("=" * 50)
    print("\nThis is a minimal application designed to support")
    print("GitLab CI pipeline testing for the First-Time Pass")
    print("Rate (FTPR) metric scraping initiative.")
    print("\nCalculator Demo:")

    calc = Calculator()
    print(f"  5 + 3 = {calc.add(5, 3)}")
    print(f"  10 - 4 = {calc.subtract(10, 4)}")
    print(f"  6 * 7 = {calc.multiply(6, 7)}")
    print(f"  20 / 4 = {calc.divide(20, 4)}")

    print("\nApplication executed successfully")
    print("=" * 50)


if __name__ == "__main__":
    main()
