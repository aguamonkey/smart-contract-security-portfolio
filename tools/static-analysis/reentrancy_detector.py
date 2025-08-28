#!/usr/bin/env python3
"""
Reentrancy Vulnerability Detector
Analyzes Solidity contracts for potential reentrancy vulnerabilities
"""

import re
import sys
from pathlib import Path

class ReentrancyDetector:
    def __init__(self):
        self.vulnerabilities = []
        
    def analyze_file(self, filepath):
        """Analyze a single Solidity file for reentrancy patterns"""
        with open(filepath, 'r') as f:
            content = f.read()
            
        # Look for dangerous patterns
        patterns = {
            'call_pattern': r'\.call\{.*?\}\(',
            'send_pattern': r'\.send\(',
            'transfer_pattern': r'\.transfer\(',
            'state_after_call': r'(call|send|transfer).*?\n.*?(=|\+=|-=)',
        }
        
        for pattern_name, pattern in patterns.items():
            matches = re.finditer(pattern, content, re.MULTILINE | re.DOTALL)
            for match in matches:
                line_num = content[:match.start()].count('\n') + 1
                self.vulnerabilities.append({
                    'file': filepath,
                    'line': line_num,
                    'pattern': pattern_name,
                    'code': match.group()[:50]
                })
    
    def report(self):
        """Generate vulnerability report"""
        if not self.vulnerabilities:
            print("✅ No obvious reentrancy vulnerabilities detected")
            return
            
        print(f"⚠️  Found {len(self.vulnerabilities)} potential vulnerabilities:\n")
        for vuln in self.vulnerabilities:
            print(f"File: {vuln['file']}")
            print(f"Line: {vuln['line']}")
            print(f"Pattern: {vuln['pattern']}")
            print(f"Code: {vuln['code']}...")
            print("-" * 40)

if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Usage: python reentrancy_detector.py <contract.sol>")
        sys.exit(1)
    
    detector = ReentrancyDetector()
    detector.analyze_file(sys.argv[1])
    detector.report()
