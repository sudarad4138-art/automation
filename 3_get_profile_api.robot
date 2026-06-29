*** Settings ***
Library    RequestsLibrary
*** Variables ***
${url}    https://reqres.in
${valid_user_id}    12
${invalid_user_id}    0
*** Test Cases ***
Get user profile success
    ${response}=    GET    ${url}/api/users/12    expected_status=200
    ${json}=    Set Variable    ${response.json()}
    Should Be Equal As Integers    ${json['data']['id']}    ${valid_user_id}
    Should Be Equal As Strings    ${json['data']['email']}    rachel.howell@reqres.in
    Should Be Equal As Strings    ${json['data']['first_name']}    Rachel
    Should Be Equal As Strings    ${json['data']['last_name']}    Howell
    Should Be Equal As Strings    ${json['data']['avatar']}    https://reqres.in/img/faces/12-image.jpg
Get user profile but user not found
    ${response}=    GET    ${url}/api/users/1234    expected_status=404

    ${json}=    Set Variable    ${response.json()}
    Should Be Empty    ${json}