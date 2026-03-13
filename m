from machine import Pin, ADC, PWM
import time

pins = [15, 14, 13, 12]
servos = [PWM(Pin(p)) for p in pins]
for s in servos: s.freq(50)

angles = [90, 90, 90, 90]
joy_x = ADC(Pin(26))
joy_y = ADC(Pin(27))
button = Pin(22, Pin.IN, Pin.PULL_UP)

def set_angle(s_idx, angle):
    angle = max(0, min(180, angle))
    duty = int(1638 + (angle / 180) * (8192 - 1638))
    servos[s_idx].duty_u16(duty)

while True:
    vx = joy_x.read_u16()
    vy = joy_y.read_u16()
    bp = not button.value()

    if bp:
        angles[3] = 40
        if vx < 20000: angles[2] = max(0, angles[2] - 2)
        if vx > 45000: angles[2] = min(180, angles[2] + 2)
    else:
        if vx < 20000: angles[0] = max(0, angles[0] - 2)
        if vx > 45000: angles[0] = min(180, angles[0] + 2)
        if vy < 20000:
            angles[1] = max(0, angles[1] - 2)
            angles[3] = max(0, angles[3] - 2)
        if vy > 45000:
            angles[1] = min(180, angles[1] + 2)
            angles[3] = min(180, angles[3] + 2)

    for i in range(4):
        set_angle(i, angles[i])
    
    time.sleep(0.02)
