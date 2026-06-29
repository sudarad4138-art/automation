*** Variables ***
${ENCRYPTED}    VTAOG
${K}            2

*** Test Cases ***
Decrypt Cipher
    @{chars}=    Evaluate    list("${ENCRYPTED}")

    ${result}=    Set Variable    ${EMPTY}

    FOR    ${char}    IN    @{chars}
        ${ascii}=      Evaluate    ord("${char}")
        ${new_ascii}=  Evaluate    ((${ascii}-65-${K}) % 26) + 65
        ${new_char}=   Evaluate    chr(${new_ascii})
        ${result}=     Catenate    SEPARATOR=    ${result}${new_char}
    END

    Log To Console    ${result}