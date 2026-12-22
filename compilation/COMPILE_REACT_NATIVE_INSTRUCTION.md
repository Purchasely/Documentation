# Compile REACT-NATIVE SDK Documentation

**Target Output:** `react-native.md`

---

## Instructions

Follow the process documented in `SDK_COMPILATION_PROCESS.md` to create comprehensive react-native SDK documentation.

## Reference Files

- **Process Guide:** `SDK_COMPILATION_PROCESS.md`
- **Reference Example:** `android.md` (already completed)
- **Context:** `AGENTS.md`

## Platform Details

**Platform:** react-native

**Language:** JavaScript/TypeScript
**Code Identifiers:** `typescript React Native`, `javascript React Native`, `ReactNative`
**Key Features:**
- npm/yarn installation
- iOS SDK through Swift Package Manager, added by `pod install` (no `pod 'Purchasely'`)
- Android gradle configuration
- `storeKit1` parameter for iOS
- `androidStores` parameter

## Step-by-Step Process

1. **Read the Process Guide**
   - Open and read `SDK_COMPILATION_PROCESS.md`
   - Understand the 13-section standard structure
   - Note the platform-specific considerations

2. **Find Source Files**
   - Search for react-native-specific documentation
   - Look in directories listed in SDK_COMPILATION_PROCESS.md
   - Extract code blocks with correct language identifiers

3. **Extract Code Examples**
   - Read each source file
   - Extract only react-native-specific code blocks
   - Preserve code comments and explanations

4. **Compile Documentation**
   - Follow the standard 13-section structure
   - Use `android.md` as a quality reference
   - Ensure completeness and accuracy

5. **Quality Check**
   - Verify all sections have content
   - Check code syntax
   - Ensure consistent formatting
   - Validate links and references

## Standard Structure

Create `react-native.md` with these sections:

1. Requirements
2. Installation
3. SDK Initialization
4. Displaying Paywalls
5. Processing Transactions
6. Paywall Action Interceptor
7. User Identification
8. Subscription Status & Entitlements
9. Custom User Attributes
10. Event Listeners
11. Pre-fetching Screens
12. Deeplinks Management
13. Platform-Specific Features
14. Troubleshooting
15. Additional Resources

## Output Location

`/Users/kevin/Purchasely/Documentation/react-native.md`

---

**Ready to compile? Let's create react-native.md following the SDK_COMPILATION_PROCESS.md guidelines.**
