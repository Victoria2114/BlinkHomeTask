# BlinkHomeTask — About This Project
First of all — thank you for the opportunity to demonstrate my skills.  
Unfortunately, I didn’t have enough time to complete one final test, and I didn’t structure the reports and logs as I usually do it at work.  

# Technical Notes
- My Maestro Version is 2.0.8  
  Some environment features (like `credentials.env`) may behave differently in this build, so I use a PowerShell script to load credentials and launch the suite.  
  Please use this command to run the project:
  ```terminal(make sure U are in your project)
  .\run_maestro.ps1
  This script runs all tests listed in suite.yaml sequentially:

# Test Logic & Improvements
If I had access to the Blink API URL, I would add API cleanup orders before each order-related test to remove existing orders —
this would ensure data consistency and make the tests more reliable.

# Personal Note
Not to criticize, but creating an order in the Blink app feels far from intuitive.
It takes some effort to understand how to complete the flow, and I believe some customers might find it confusing as well.