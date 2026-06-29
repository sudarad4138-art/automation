*** Settings ***
Library    Collections

*** Variables ***
@{LIST_A}    1    2    3    5    6    8    9
@{LIST_B}    3    2    1    5    6    0

*** Test Cases ***
Find Duplicate Items
    ${duplicates}=    Evaluate    list(set(${LIST_A}).intersection(set(${LIST_B})))
    ...    # intersection = หาข้อมูลซ้ำ ระหว่างสองชุด

    Log To Console    ${duplicates}