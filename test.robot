*** Settings ***
Library    RequestsLibrary

*** Variables ***
${BASE_URL}    https://reqres.in

*** Test Cases ***
Get user profile success
    [Documentation]    เคสที่ 1: ดึงข้อมูลผู้ใช้ที่มีอยู่จริง (ID: 12) ต้องสำเร็จ
    
    # 1. ยิงประตูส่ง Request แบบ GET ไปที่ URL ปลายทาง
    ${response}=    GET    ${BASE_URL}/api/users/12    expected_status=200
    
    # 2. แกะกล่องคำตอบที่ได้จากเซิร์ฟเวอร์ให้ออกมาเป็นโครงสร้างข้อมูล (JSON)
    ${json}=    Set Variable    ${response.json()}
    
    # 3. ตรวจข้อสอบข้อมูลข้างในว่าตรงตามที่โจทย์สั่งไหม
    Should Be Equal As Integers    ${json['data']['id']}    12
    Should Be Equal As Strings     ${json['data']['email']}    rachel.howell@reqres.in
    Should Be Equal As Strings     ${json['data']['first_name']}    Rachel
    Should Be Equal As Strings     ${json['data']['last_name']}     Howell
    Should Be Equal As Strings     ${json['data']['avatar']}        https://reqres.in/img/faces/12-image.jpg

Get user profile but user not found
    [Documentation]    เคสที่ 2: ค้นหาผู้ใช้ที่ไม่มีอยู่จริง (ID: 1234) ต้องได้ 404
    
    # 1. ยิงไปหาคนที่ไม่รู้จัก สั่งให้รอรับโค้ด 404 กลับมา
    ${response}=    GET    ${BASE_URL}/api/users/1234    expected_status=404
    
    # 2. แกะกล่องออกมาดูว่าข้อมูลว่างเปล่าจริงไหม
    ${json}=    Set Variable    ${response.json()}
    
    # 3. ตรวจว่าในกล่องคำตอบต้องว่างเปล่าไม่มีข้อมูลอะไรส่งมา ({})
    Should Be Empty    ${json}