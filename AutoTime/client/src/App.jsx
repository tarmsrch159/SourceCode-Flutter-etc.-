import React, { useRef, useState, useEffect } from 'react';
import reactLogo from './assets/react.svg'
import viteLogo from '/vite.svg'
import './App.css'
import { Form, Container, Col, Row, Button, Alert } from 'react-bootstrap';
import { format, addHours, addMinutes, subHours, subMinutes } from 'date-fns';
function App() {

  const [copied, setCopied] = useState(false);
  const [plus, setPlus] = useState(false);
  const textRef = useRef(null);
  const styleCustom = { display: 'flex', flexDirection: 'column', alignItems: 'center', justifyContent: 'center', minHeight: '100vh' }


  const copyToClipboard = () => {
    textRef.current.select();
    document.execCommand('copy');
    setCopied(true);
  };

  const [timeAdded, settimeAdded] = useState(new Date());
  let time_2 = format(timeAdded, 'HH:mm')


  const addHour = () => {
    settimeAdded(addHours(timeAdded, 1));
    setPlus(!false)
  };

  const add24Hours = () => {
    settimeAdded(addHours(timeAdded, 24));
    setPlus(!false)
  };

  const addThirtyMinutes = () => {
    settimeAdded(addMinutes(timeAdded, 30));
    setPlus(!false)
  };

  const addTenMinutes = () => {
    settimeAdded(addMinutes(timeAdded, 10));
    setPlus(!false)
  };

  const addFiveMinutes = () => {
    settimeAdded(addMinutes(timeAdded, 5));
    setPlus(!false)
  };

  const subtractHour = () => {
    settimeAdded(subHours(timeAdded, 1));
    setPlus(false)
  };

  const subtractThirtyMinutes = () => {
    settimeAdded(subMinutes(timeAdded, 30));
    setPlus(false)
  };

  const subtractTenMinutes = () => {
    settimeAdded(subMinutes(timeAdded, 10));
    setPlus(false)
  };

  const subtractFiveMinutes = () => {
    settimeAdded(subMinutes(timeAdded, 5));
    setPlus(false)
  };

  const currentTime = () => {
    settimeAdded(new Date())
  };

  return (
    <>
      <Container >
        <Col style={styleCustom}>
          <Form.Control
            ref={textRef}
            value={`หมดเวลา 🍅( ${format(timeAdded, 'HH:mm')} )เล่นเกมให้สนุกนะครับ ต่อเวลาโอนบัญชีเดิมเลยนะครับ อย่าลืมออกให้ตรงเวลานะค้าบ🩸`}
          />
          <br />
          <Row xl='auto'>
            <Col>
              <Button variant="primary" style={{ width: '100%' }} onClick={copyToClipboard}>
                คัดลอก
              </Button>


            </Col>
            <Col>
              <Button variant="primary" style={{ width: '100%' }} onClick={currentTime}>
                รีเซ็ตเวลาปัจจุบัน
              </Button>
            </Col>
          </Row>
          <br />
          <Row xl='auto'>
            <Col>
              <Button variant="primary" style={{ width: '100%' }} onClick={addFiveMinutes}>+ 5 นาที</Button>
            </Col>
            <Col>
              <Button variant="primary" style={{ width: '100%' }} onClick={addTenMinutes}>+ 10 นาที</Button>
            </Col>
            <Col>
              <Button variant="primary" style={{ width: '100%' }} onClick={addThirtyMinutes}>+ 30 นาที</Button>
            </Col>
            <Col>
              <Button variant="primary" style={{ width: '100%' }} onClick={addHour}>+ 1 ชั่วโมง</Button>
            </Col>

          </Row>
          <br />
          <Row xl='auto'>
            <Col>
              <Button variant="danger" style={{ width: '100%' }} onClick={subtractFiveMinutes}>- 5 นาที</Button>
            </Col>
            <Col>
              <Button variant="danger" style={{ width: '100%' }} onClick={subtractTenMinutes}>- 10 นาที</Button>
            </Col>
            <Col>
              <Button variant="danger" style={{ width: '100%' }} onClick={subtractThirtyMinutes}>- 30 นาที</Button>
            </Col>
            <Col>
              <Button variant="danger" style={{ width: '100%' }} onClick={subtractHour}>- 1 ชั่วโมง</Button>
            </Col>
          </Row>
          <br />
          {/* <Row>
            {plus ? <Alert variant='success'>
              เพิ่มเวลาจ้า
            </Alert> : <Alert variant='danger'>
              ลดเวลาจ้า
            </Alert>}
          </Row> */}
          <Row>
            {copied ? <Alert variant='success'>
              คัดลอกเรียบร้อยจ้า
            </Alert> : null}
          </Row>
        </Col>
      </Container>
    </>
  )
}

export default App
