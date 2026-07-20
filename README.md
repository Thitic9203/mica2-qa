# MICA2 QA Workspace

Helix QA assistant workspace for the **MICA2** project.

Helix skills embedded directly — no separate install needed.

**MICA2 Workspace version: v0.1.0**

## Quick start

Open this folder in **Claude Code** and trust the project. The SessionStart hook injects MICA2 context automatically.

Before first use, fill in [`references/mica2-project-guide.md`](references/mica2-project-guide.md) with the real Jira domain/key, board, Confluence space, Figma file, Qase project, test-env URLs, etc. — the skills read that file instead of asking every session.

---

## 🧑‍🔧 สำหรับคนที่จะมา custom skill (เริ่มต้นยังไง)

### 1. โครงสร้างไฟล์ที่ต้องรู้จัก

```
skills/helix/SKILL.md              ← router skill — ตัวเข้าประตูหลัก แสดงเมนู 5 ตัวเลือก
skills/deprecated/<name>/WORKFLOW.md  ← ตัว workflow จริงของแต่ละ skill
                                       (ชื่อโฟลเดอร์ "deprecated" แต่ไฟล์ยัง active — 
                                        helix route มาที่นี่ อย่าสับสนกับ skills/in-progress/)
skills/in-progress/                ← ที่พักของ skill ที่ยังไม่พร้อมปล่อยใช้จริง
commands/helix.md                  ← เมนูหลักที่ user เห็นตอนพิมพ์ /helix
commands/<workflow>.md             ← 1 ไฟล์ต่อ 1 คำสั่ง (/tc-fe-prep, /retest-bug, ...)
references/                        ← กฎ/ฟอร์แมตที่ skill หลายตัวใช้ร่วมกัน (ลิงก์ไป ไม่ copy-paste)
references/mica2-project-guide.md  ← ข้อมูล project จริง (Jira/Confluence/Figma/env ฯลฯ) — ไฟล์เดียวที่ใส่ข้อมูลจริงได้
```

**กฎทอง:** ไฟล์ใต้ `skills/` `references/` `commands/` (ยกเว้น `mica2-project-guide.md`) ต้อง **generic เสมอ** — ห้ามใส่ URL/account/ID จริงของโปรเจกต์ตรงๆ ใช้ placeholder แทน เช่น `{ISSUE_KEY}` `{JIRA_DOMAIN}` `{PORTAL}` (ดูตัวอย่างที่อนุญาต/ห้ามเต็มๆ ที่ [`references/portable-content.md`](references/portable-content.md)) ข้อมูลจริงของโปรเจกต์นี้ใส่ไว้ที่เดียวคือ `references/mica2-project-guide.md`

### 2. ขั้นตอนตั้งค่าครั้งแรก (ทำครั้งเดียวต่อ clone)

1. `git clone` repo นี้ แล้วเปิดด้วย Claude Code (จะเจอ prompt "trust this folder" → กด trust)
2. เปิด [`references/mica2-project-guide.md`](references/mica2-project-guide.md) แล้วกรอกข้อมูลจริงแทน `{PLACEHOLDER}` ทุกช่อง (Jira domain/key/board, Confluence, Figma, Qase, test env URL, auth flow, ฯลฯ) — ไม่ต้องรีบกรอกครบทุกอย่างตั้งแต่แรก เจอคำถามจาก AI ระหว่างใช้งานแล้วค่อยเติมทีหลังก็ได้ (ดู [`CLAUDE.md`](CLAUDE.md) § Workspace Guide Pattern)
3. เปิด git hook ป้องกันหลุด secret: `bash scripts/setup-hooks.sh` — ทำครั้งเดียวต่อ clone เท่านั้น หลังจากนี้ commit ที่มี URL/token จริงหลุดเข้า `skills/`/`references/`/`commands/` จะถูกบล็อกอัตโนมัติ

### 3. จะแก้ skill เดิม หรือเพิ่ม skill ใหม่ ทำยังไง

- **แก้ skill ที่มีอยู่:** เปิด `skills/deprecated/<name>/WORKFLOW.md` แก้เนื้อหาได้ตรงๆ (ไม่ต้อง rename/ย้ายไฟล์) ถ้ากติกาที่แก้ใช้ร่วมกันหลาย skill ให้แก้ที่ `references/*.md` แล้วลิงก์จากสกิล แทนการ copy วางซ้ำ
- **เพิ่ม skill ใหม่ทั้งหมด:**
  1. สร้างโฟลเดอร์ `skills/in-progress/<new-skill-name>/` พร้อม `WORKFLOW.md` (ใช้ frontmatter แบบเดียวกับสกิลอื่น — ดูตัวอย่างที่ `skills/deprecated/create-bug-workflow/WORKFLOW.md` บรรทัดบนสุด: `name` / `description` (บอกว่าใช้เมื่อไหร่ + ห้ามใช้เมื่อไหร่))
  2. เขียนไฟล์ `commands/<new-skill>.md` คู่กัน (เอาไว้ให้เรียกตรงด้วย `/<new-skill>`)
  3. ทดสอบจนมั่นใจ ค่อยย้ายจาก `skills/in-progress/` → `skills/deprecated/<name>/` (ชื่อโฟลเดอร์งงๆ แต่ตามธรรมเนียม repo นี้ที่นี่คือที่อยู่ของสกิล active)
  4. เพิ่มแถวใหม่ใน [`references/skill-routing.md`](references/skill-routing.md) และในเมนูของ [`skills/helix/SKILL.md`](skills/helix/SKILL.md) + [`commands/helix.md`](commands/helix.md) ให้ผู้ใช้เรียกผ่านเมนู `/helix` ได้ด้วย
  5. ทุก skill/command ต้องทำตาม [`references/shared-preamble.md`](references/shared-preamble.md) (ภาษาอังกฤษในแชท, ประกาศตัวก่อนเริ่ม, evidence gate ก่อนบอกว่า "เสร็จ" ฯลฯ)
- **ก่อน commit:** ตรวจว่าไม่มี path เครื่องตัวเอง (`/Users/...`), ไม่มี issue key/URL จริงของลูกค้าอื่น, ใช้ placeholder ครบ — ไม่งั้น `scripts/hooks/pre-commit` จะ block (ดู [`CLAUDE.md`](CLAUDE.md) § Secret hygiene)

---

## 🙋 สำหรับผู้ใช้งาน (QA/tester ที่จะมาเรียกใช้ skill)

### เริ่มต้นยังไง

1. เปิดโฟลเดอร์นี้ด้วย **Claude Code** (กด trust ถ้าถามครั้งแรก) — ไม่ต้อง install อะไรเพิ่ม สกิลอยู่ในนี้หมดแล้ว
2. พิมพ์ `/helix` แล้วกด Enter — จะเจอเมนู 5 ตัวเลือกให้เลือก work flow

### วิธีเรียกใช้ — 2 แบบ

**แบบที่ 1 — ผ่านเมนู `/helix` (ไม่แน่ใจว่าจะเลือกอะไร):**

```
/helix
```
ระบบจะถามกลับมาเป็นเมนู 1–6 ให้เลือก แล้วพิมพ์ตัวเลข หรือชื่อ workflow ตอบกลับ เช่น พิมพ์ `1` หรือ `TC FE Preparation`

**แบบที่ 2 — เรียกตรงด้วยคำสั่งเฉพาะ (รู้อยู่แล้วว่าต้องการอะไร) — เร็วกว่า ข้ามเมนู:**

| คำสั่ง | ใช้เมื่อไหร่ |
|---------|-------------|
| `/tc-fe-prep` | อยากได้ test case ฝั่ง Frontend จาก story (AC/EC) — output เป็น comment ลง Jira + ไฟล์ CSV แนบ |
| `/tc-api-prep` | อยากได้ test case ฝั่ง API จาก spec + Swagger |
| `/retest-bug` | มี bug ที่ dev แก้แล้ว อยาก verify ว่าแก้จริงไหม |
| `/testing-ticket` | อยากให้รัน Playwright ทดสอบ ticket หนึ่งใบ |
| `/create-bug` | เจอปัญหา อยากเปิด bug บน Jira/GitHub |

ตัวอย่าง: พิมพ์ `/retest-bug MICA2-123` หรือแค่พิมพ์เป็นประโยคธรรมดาก็ได้ เช่น "retest bug MICA2-123 ให้หน่อย" — ระบบจะดักคำและ route ไปสกิลที่ถูกต้องให้เอง (ไม่จำเป็นต้องพิมพ์ `/` ก็ได้ ถ้าพูดชัดว่าต้องการอะไร)

### สิ่งที่ต้องเตรียมก่อนเรียกแต่ละ workflow (โดยทั่วไป)

- **Jira issue key หรือ URL** ของ ticket/bug ที่จะทำงานด้วย
- ถ้าเป็น `/testing-ticket` หรือ workflow ที่ต้องเข้าระบบจริง: URL ของ test environment + username/password (ระบบจะถามถ้ายังไม่มีใน `references/mica2-project-guide.md`)
- ถ้าเป็น `/tc-api-prep`: ลิงก์ spec หรือ Swagger/OpenAPI
- ระบบจะถามข้อมูลที่ขาดเองระหว่างทำงาน ไม่ต้องเตรียมครบเป๊ะตั้งแต่แรก

### จุดที่ต้อง confirm กับ user เสมอ (ไม่ auto ทำให้)

ทุก workflow จะ**หยุดถามก่อน**ทำ action ที่กระทบของจริง เช่น ก่อนโพสต์ comment ลง Jira, ก่อนเปลี่ยน status ticket, ก่อนเปิด bug ใหม่ — AI จะสรุปให้ดูก่อนแล้วรอ user confirm ทุกครั้ง

---

## Helix commands

| Command | What it does |
|---------|-------------|
| `/helix` | Main menu — pick a workflow |
| `/tc-fe-prep` | Frontend TC (Thai) from a story — รีเช็คคำจาก TC glossary ให้ยืนยันก่อน แล้ว outputs Jira comment + สูงสุด 5 CSV attachments (Draft_Jira, Import_Qase, Unit_Test, Integration_Test, System_Test) |
| `/tc-api-prep` | API test cases from spec + Swagger |
| `/retest-bug` | Verify a fix on a Jira bug, add evidence, comment |
| `/testing-ticket` | Playwright test for a ticket, optionally update results |
| `/create-bug` | Open bug(s) on Jira |

## Project config

All MICA2-specific config (Jira domain/key, board, Confluence, Figma, Qase, test env URLs, default assignee, etc.) lives in [`references/mica2-project-guide.md`](references/mica2-project-guide.md) — currently placeholders. Update it as real info arrives; AI reads it before asking questions.

---

## ตัวอย่างผลลัพธ์ TC FE Prep

> ตัวอย่างจาก story สมมติ **MICA2-142 — Admin อนุมัติหรือปฏิเสธคำขอเข้าร่วมคอร์ส**
> 3 AC/EC → 5 TCs: Unit Test ×1 · Integration Test ×1 · System Test ×3

---

### 💬 เม้นใน Jira

<details>
<summary>คลิกเพื่อดูตัวอย่าง comment ที่โพสต์ใน Jira</summary>

Draft TC FE as below — ดูรายละเอียด Precondition / Steps / Expected ได้ในไฟล์แนบ

**Shared data preparation (all TCs):**

1. เข้าสู่ระบบ Admin Portal ด้วยบทบาท Admin
2. ไปที่เมนู **จัดการคอร์ส** → เลือกคอร์ส **Demo-Course**
3. เปิดแท็บ **คำขอเข้าร่วม**
4. ตรวจสอบว่ามีคำขอในสถานะ **รอการอนุมัติ** อย่างน้อย 1 รายการ (ถ้าไม่มี: สร้างคำขอใหม่ผ่านบัญชี test.learner01@example.com)
5. ใช้คำขอของ **test.learner01@example.com** เป็นเป้าหมายสำหรับทุกเคสด้านล่าง

| **AC/EC Ref** | **Services Impacted** | **ID** | **Test Title** | **Priority** | **Type** |
| --- | --- | --- | --- | --- | --- |
| EC_01 | Frontend Utils | 1 | validateRejectionReason คืน false เมื่อเหตุผลว่างเปล่า | Low | Unit Test |
| AC_02 | **1.** Enrollment Service **2.** Email Service | 2 | Email แจ้งอนุมัติถูกส่งไปยังผู้เรียน | Medium | Integration Test |
| AC_01 | Portal | 3 | แสดงรายการคำขอรอการอนุมัติ | Medium | System Test |
| AC_02 | **1.** Portal **2.** Enrollment Service | 4 | อนุมัติคำขอเข้าร่วมสำเร็จ | High | System Test |
| EC_01 | Portal | 5 | ป้องกันปฏิเสธโดยไม่มีเหตุผล | High | System Test |

**Remark — Type coverage:**
- มี *Unit Test* 1 เคส (TC 1)
- มี *Integration Test* 1 เคส (TC 2)
- มี *System Test* 3 เคส (TC 3–5)

📎 **Attachments:**
- [Draft\_Jira\_MICA2-142.csv](https://{JIRA_DOMAIN}/secure/attachment/{ID}/Draft_Jira_MICA2-142.csv)
- [Import\_Qase\_MICA2-142.csv](https://{JIRA_DOMAIN}/secure/attachment/{ID}/Import_Qase_MICA2-142.csv)
- [Unit\_Test\_MICA2-142.csv](https://{JIRA_DOMAIN}/secure/attachment/{ID}/Unit_Test_MICA2-142.csv)
- [Integration\_Test\_MICA2-142.csv](https://{JIRA_DOMAIN}/secure/attachment/{ID}/Integration_Test_MICA2-142.csv)
- [System\_Test\_MICA2-142.csv](https://{JIRA_DOMAIN}/secure/attachment/{ID}/System_Test_MICA2-142.csv)

⚠️ Disclaimer: ข้อมูลนี้เป็นเพียง Draft Version ที่ได้จากการใช้ Skill เท่านั้น (TC ครบตาม AC & EC) เนื้อหาทั้งหมดจำเป็นต้องได้รับการรีวิวและอัปเดตโดยทีม QA ก่อนนำไปใส่ในไฟล์เอกสารส่งมอบ และทำการนำ TC ไป Import เข้าสู่ Qase.io

</details>

---

### 📎 Attachments (CSV)

> ไฟล์ CSV เป็น standalone — คอลัมน์ Precondition จึงรวม shared data preparation ทุกขั้นตอนไว้ในตารางโดยตรง ไม่มี section แยกด้านบน

<details>
<summary>Draft_Jira_MICA2-142.csv — ตาราง 10 คอลัมน์สำหรับ Jira (ทุกประเภท รวม 5 TC, เรียง Unit → Integration → System)</summary>

| Acceptance Criteria | Services Impacted | TC ID | Test Title | Precondition | Test Data | Test Steps | Expected Result | Priority | Type |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| EC_01: ปฏิเสธโดยไม่ระบุเหตุผล → ระบบแสดง error ห้ามบันทึก | Frontend Utils | 1 | validateRejectionReason คืน false เมื่อเหตุผลว่างเปล่า | 1. เข้าสู่ระบบ Admin Portal ด้วยบทบาท Admin<br>2. ไปที่เมนู จัดการคอร์ส → เลือกคอร์ส Demo-Course<br>3. เปิดแท็บ คำขอเข้าร่วม<br>4. ตรวจสอบว่ามีคำขอสถานะ รอการอนุมัติ อย่างน้อย 1 รายการ<br>5. ใช้คำขอของ test.learner01@example.com เป็นเป้าหมาย | reason: (ว่าง) | 1. เรียก validateRejectionReason โดยส่งค่า reason ว่าง | 1. ฟังก์ชันคืนค่า false<br>2. ไม่มี network request ถูกส่ง | Low | Unit Test |
| AC_02: Admin อนุมัติคำขอ → สถานะอัปเดต + ส่ง email แจ้งผู้เรียน | 1. Enrollment Service<br>2. Email Service | 2 | Email แจ้งอนุมัติถูกส่งไปยังผู้เรียน | 1. เข้าสู่ระบบ Admin Portal ด้วยบทบาท Admin<br>2. ไปที่เมนู จัดการคอร์ส → เลือกคอร์ส Demo-Course<br>3. เปิดแท็บ คำขอเข้าร่วม<br>4. ตรวจสอบว่ามีคำขอสถานะ รอการอนุมัติ อย่างน้อย 1 รายการ<br>5. ใช้คำขอของ test.learner01@example.com เป็นเป้าหมาย<br>6. เปิด inbox ของ test.learner01@example.com ในแท็บอื่น | Email: test.learner01@example.com | 1. Admin อนุมัติคำขอตาม TC 4<br>2. ตรวจสอบ inbox ของ test.learner01 | 1. ได้รับ email หัวข้อ "คำขอของคุณได้รับการอนุมัติ"<br>2. email มีชื่อคอร์สและลิงก์เข้าเรียน | Medium | Integration Test |
| AC_01: Admin เห็นรายการคำขอที่รอการอนุมัติ | Portal | 3 | แสดงรายการคำขอรอการอนุมัติ | 1. เข้าสู่ระบบ Admin Portal ด้วยบทบาท Admin<br>2. ไปที่เมนู จัดการคอร์ส → เลือกคอร์ส Demo-Course<br>3. เปิดแท็บ คำขอเข้าร่วม<br>4. ตรวจสอบว่ามีคำขอสถานะ รอการอนุมัติ อย่างน้อย 1 รายการ<br>5. ใช้คำขอของ test.learner01@example.com เป็นเป้าหมาย | - | 1. ไปที่แท็บ คำขอเข้าร่วม | 1. รายการคำขอแสดงผล<br>2. เห็นคอลัมน์ ชื่อ / วันที่ / สถานะ ครบ | Medium | System Test |
| AC_02: Admin อนุมัติคำขอ → สถานะอัปเดต + ส่ง email แจ้งผู้เรียน | 1. Portal<br>2. Enrollment Service | 4 | อนุมัติคำขอเข้าร่วมสำเร็จ | 1. เข้าสู่ระบบ Admin Portal ด้วยบทบาท Admin<br>2. ไปที่เมนู จัดการคอร์ส → เลือกคอร์ส Demo-Course<br>3. เปิดแท็บ คำขอเข้าร่วม<br>4. ตรวจสอบว่ามีคำขอสถานะ รอการอนุมัติ อย่างน้อย 1 รายการ<br>5. ใช้คำขอของ test.learner01@example.com เป็นเป้าหมาย<br>6. คำขอของ test.learner01 อยู่ในสถานะ รอการอนุมัติ | คำขอของ test.learner01@example.com | 1. คลิก อนุมัติ ที่แถว test.learner01<br>2. ยืนยันใน modal | 1. สถานะเปลี่ยนเป็น อนุมัติแล้ว<br>2. แถวหายจากรายการ รอการอนุมัติ | High | System Test |
| EC_01: ปฏิเสธโดยไม่ระบุเหตุผล → ระบบแสดง error ห้ามบันทึก | Portal | 5 | ป้องกันปฏิเสธโดยไม่มีเหตุผล | 1. เข้าสู่ระบบ Admin Portal ด้วยบทบาท Admin<br>2. ไปที่เมนู จัดการคอร์ส → เลือกคอร์ส Demo-Course<br>3. เปิดแท็บ คำขอเข้าร่วม<br>4. ตรวจสอบว่ามีคำขอสถานะ รอการอนุมัติ อย่างน้อย 1 รายการ<br>5. ใช้คำขอของ test.learner01@example.com เป็นเป้าหมาย<br>6. modal ปฏิเสธเปิดอยู่ | ช่องเหตุผล: (ว่าง) | 1. คลิก ปฏิเสธ<br>2. ไม่กรอกเหตุผลใน modal<br>3. คลิก บันทึก | 1. ระบบแสดง error "กรุณาระบุเหตุผล"<br>2. modal ยังคงเปิดอยู่<br>3. สถานะคำขอไม่เปลี่ยน | High | System Test |

</details>

<details>
<summary>Import_Qase_MICA2-142.csv — สำหรับนำเข้า Qase.io (เรียง Unit → Integration → System)</summary>

| AC/EC | Title | Preconditions | Priority | Type | Status | Suite | Steps – Action | Steps – Expected | Steps – Data | Tags |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| EC_01 — ปฏิเสธโดยไม่ระบุเหตุผล → ระบบแสดง error ห้ามบันทึก | validateRejectionReason คืน false เมื่อเหตุผลว่างเปล่า | 1. เข้าสู่ระบบ Admin Portal ด้วยบทบาท Admin<br>2. ไปที่เมนู จัดการคอร์ส → เลือกคอร์ส Demo-Course<br>3. เปิดแท็บ คำขอเข้าร่วม<br>4. ตรวจสอบว่ามีคำขอสถานะ รอการอนุมัติ อย่างน้อย 1 รายการ<br>5. ใช้คำขอของ test.learner01@example.com เป็นเป้าหมาย | Low | Unit Test | Done | Course Management > Enrollment Requests | 1. เรียก validateRejectionReason โดยส่งค่า reason ว่าง | 1. ฟังก์ชันคืนค่า false<br>2. ไม่มี network request ถูกส่ง | reason: (ว่าง) | EC_01, ปฏิเสธโดยไม่ระบุเหตุผล → ระบบแสดง error ห้ามบันทึก |
| AC_02 — Admin อนุมัติคำขอ → สถานะอัปเดต + ส่ง email แจ้งผู้เรียน | Email แจ้งอนุมัติถูกส่งไปยังผู้เรียน | 1. เข้าสู่ระบบ Admin Portal ด้วยบทบาท Admin<br>2. ไปที่เมนู จัดการคอร์ส → เลือกคอร์ส Demo-Course<br>3. เปิดแท็บ คำขอเข้าร่วม<br>4. ตรวจสอบว่ามีคำขอสถานะ รอการอนุมัติ อย่างน้อย 1 รายการ<br>5. ใช้คำขอของ test.learner01@example.com เป็นเป้าหมาย<br>6. เปิด inbox ของ test.learner01@example.com ในแท็บอื่น | Medium | Integration Test | Done | Course Management > Enrollment Requests | 1. Admin อนุมัติคำขอตาม TC 4<br>2. ตรวจสอบ inbox ของ test.learner01 | 1. ได้รับ email หัวข้อ "คำขอของคุณได้รับการอนุมัติ"<br>2. email มีชื่อคอร์สและลิงก์เข้าเรียน | Email: test.learner01@example.com | AC_02, Admin อนุมัติคำขอ → สถานะอัปเดต + ส่ง email แจ้งผู้เรียน |
| AC_01 — Admin เห็นรายการคำขอที่รอการอนุมัติ | แสดงรายการคำขอรอการอนุมัติ | 1. เข้าสู่ระบบ Admin Portal ด้วยบทบาท Admin<br>2. ไปที่เมนู จัดการคอร์ส → เลือกคอร์ส Demo-Course<br>3. เปิดแท็บ คำขอเข้าร่วม<br>4. ตรวจสอบว่ามีคำขอสถานะ รอการอนุมัติ อย่างน้อย 1 รายการ<br>5. ใช้คำขอของ test.learner01@example.com เป็นเป้าหมาย | Medium | System Test | Done | Course Management > Enrollment Requests | 1. ไปที่แท็บ คำขอเข้าร่วม | 1. รายการคำขอแสดงผล<br>2. เห็นคอลัมน์ ชื่อ / วันที่ / สถานะ ครบ | - | AC_01, Admin เห็นรายการคำขอที่รอการอนุมัติ |
| AC_02 — Admin อนุมัติคำขอ → สถานะอัปเดต + ส่ง email แจ้งผู้เรียน | อนุมัติคำขอเข้าร่วมสำเร็จ | 1. เข้าสู่ระบบ Admin Portal ด้วยบทบาท Admin<br>2. ไปที่เมนู จัดการคอร์ส → เลือกคอร์ส Demo-Course<br>3. เปิดแท็บ คำขอเข้าร่วม<br>4. ตรวจสอบว่ามีคำขอสถานะ รอการอนุมัติ อย่างน้อย 1 รายการ<br>5. ใช้คำขอของ test.learner01@example.com เป็นเป้าหมาย<br>6. คำขอของ test.learner01 อยู่ในสถานะ รอการอนุมัติ | High | System Test | Done | Course Management > Enrollment Requests | 1. คลิก อนุมัติ ที่แถว test.learner01<br>2. ยืนยันใน modal | 1. สถานะเปลี่ยนเป็น อนุมัติแล้ว<br>2. แถวหายจากรายการ รอการอนุมัติ | คำขอของ test.learner01@example.com | AC_02, Admin อนุมัติคำขอ → สถานะอัปเดต + ส่ง email แจ้งผู้เรียน |
| EC_01 — ปฏิเสธโดยไม่ระบุเหตุผล → ระบบแสดง error ห้ามบันทึก | ป้องกันปฏิเสธโดยไม่มีเหตุผล | 1. เข้าสู่ระบบ Admin Portal ด้วยบทบาท Admin<br>2. ไปที่เมนู จัดการคอร์ส → เลือกคอร์ส Demo-Course<br>3. เปิดแท็บ คำขอเข้าร่วม<br>4. ตรวจสอบว่ามีคำขอสถานะ รอการอนุมัติ อย่างน้อย 1 รายการ<br>5. ใช้คำขอของ test.learner01@example.com เป็นเป้าหมาย<br>6. modal ปฏิเสธเปิดอยู่ | High | System Test | Done | Course Management > Enrollment Requests | 1. คลิก ปฏิเสธ<br>2. ไม่กรอกเหตุผลใน modal<br>3. คลิก บันทึก | 1. ระบบแสดง error "กรุณาระบุเหตุผล"<br>2. modal ยังคงเปิดอยู่<br>3. สถานะคำขอไม่เปลี่ยน | ช่องเหตุผล: (ว่าง) | EC_01, ปฏิเสธโดยไม่ระบุเหตุผล → ระบบแสดง error ห้ามบันทึก |

</details>

<details>
<summary>Unit_Test_MICA2-142.csv — Unit Test 1 TC (TC 1)</summary>

| Acceptance Criteria | Services Impacted | TC ID | Test Title | Precondition | Test Data | Test Steps | Expected Result | Priority | Type |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| EC_01: ปฏิเสธโดยไม่ระบุเหตุผล → ระบบแสดง error ห้ามบันทึก | Frontend Utils | 1 | validateRejectionReason คืน false เมื่อเหตุผลว่างเปล่า | 1. เข้าสู่ระบบ Admin Portal ด้วยบทบาท Admin<br>2. ไปที่เมนู จัดการคอร์ส → เลือกคอร์ส Demo-Course<br>3. เปิดแท็บ คำขอเข้าร่วม<br>4. ตรวจสอบว่ามีคำขอสถานะ รอการอนุมัติ อย่างน้อย 1 รายการ<br>5. ใช้คำขอของ test.learner01@example.com เป็นเป้าหมาย | reason: (ว่าง) | 1. เรียก validateRejectionReason โดยส่งค่า reason ว่าง | 1. ฟังก์ชันคืนค่า false<br>2. ไม่มี network request ถูกส่ง | Low | Unit Test |

</details>

<details>
<summary>Integration_Test_MICA2-142.csv — Integration Test 1 TC (TC 2)</summary>

| Acceptance Criteria | Services Impacted | TC ID | Test Title | Precondition | Test Data | Test Steps | Expected Result | Priority | Type |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| AC_02: Admin อนุมัติคำขอ → สถานะอัปเดต + ส่ง email แจ้งผู้เรียน | 1. Enrollment Service<br>2. Email Service | 2 | Email แจ้งอนุมัติถูกส่งไปยังผู้เรียน | 1. เข้าสู่ระบบ Admin Portal ด้วยบทบาท Admin<br>2. ไปที่เมนู จัดการคอร์ส → เลือกคอร์ส Demo-Course<br>3. เปิดแท็บ คำขอเข้าร่วม<br>4. ตรวจสอบว่ามีคำขอสถานะ รอการอนุมัติ อย่างน้อย 1 รายการ<br>5. ใช้คำขอของ test.learner01@example.com เป็นเป้าหมาย<br>6. เปิด inbox ของ test.learner01@example.com ในแท็บอื่น | Email: test.learner01@example.com | 1. Admin อนุมัติคำขอตาม TC 4<br>2. ตรวจสอบ inbox ของ test.learner01 | 1. ได้รับ email หัวข้อ "คำขอของคุณได้รับการอนุมัติ"<br>2. email มีชื่อคอร์สและลิงก์เข้าเรียน | Medium | Integration Test |

</details>

<details>
<summary>System_Test_MICA2-142.csv — System Test 3 TC (TC 3–5)</summary>

| Acceptance Criteria | Services Impacted | TC ID | Test Title | Precondition | Test Data | Test Steps | Expected Result | Priority | Type |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| AC_01: Admin เห็นรายการคำขอที่รอการอนุมัติ | Portal | 3 | แสดงรายการคำขอรอการอนุมัติ | 1. เข้าสู่ระบบ Admin Portal ด้วยบทบาท Admin<br>2. ไปที่เมนู จัดการคอร์ส → เลือกคอร์ส Demo-Course<br>3. เปิดแท็บ คำขอเข้าร่วม<br>4. ตรวจสอบว่ามีคำขอสถานะ รอการอนุมัติ อย่างน้อย 1 รายการ<br>5. ใช้คำขอของ test.learner01@example.com เป็นเป้าหมาย | - | 1. ไปที่แท็บ คำขอเข้าร่วม | 1. รายการคำขอแสดงผล<br>2. เห็นคอลัมน์ ชื่อ / วันที่ / สถานะ ครบ | Medium | System Test |
| AC_02: Admin อนุมัติคำขอ → สถานะอัปเดต + ส่ง email แจ้งผู้เรียน | 1. Portal<br>2. Enrollment Service | 4 | อนุมัติคำขอเข้าร่วมสำเร็จ | 1. เข้าสู่ระบบ Admin Portal ด้วยบทบาท Admin<br>2. ไปที่เมนู จัดการคอร์ส → เลือกคอร์ส Demo-Course<br>3. เปิดแท็บ คำขอเข้าร่วม<br>4. ตรวจสอบว่ามีคำขอสถานะ รอการอนุมัติ อย่างน้อย 1 รายการ<br>5. ใช้คำขอของ test.learner01@example.com เป็นเป้าหมาย<br>6. คำขอของ test.learner01 อยู่ในสถานะ รอการอนุมัติ | คำขอของ test.learner01@example.com | 1. คลิก อนุมัติ ที่แถว test.learner01<br>2. ยืนยันใน modal | 1. สถานะเปลี่ยนเป็น อนุมัติแล้ว<br>2. แถวหายจากรายการ รอการอนุมัติ | High | System Test |
| EC_01: ปฏิเสธโดยไม่ระบุเหตุผล → ระบบแสดง error ห้ามบันทึก | Portal | 5 | ป้องกันปฏิเสธโดยไม่มีเหตุผล | 1. เข้าสู่ระบบ Admin Portal ด้วยบทบาท Admin<br>2. ไปที่เมนู จัดการคอร์ส → เลือกคอร์ส Demo-Course<br>3. เปิดแท็บ คำขอเข้าร่วม<br>4. ตรวจสอบว่ามีคำขอสถานะ รอการอนุมัติ อย่างน้อย 1 รายการ<br>5. ใช้คำขอของ test.learner01@example.com เป็นเป้าหมาย<br>6. modal ปฏิเสธเปิดอยู่ | ช่องเหตุผล: (ว่าง) | 1. คลิก ปฏิเสธ<br>2. ไม่กรอกเหตุผลใน modal<br>3. คลิก บันทึก | 1. ระบบแสดง error "กรุณาระบุเหตุผล"<br>2. modal ยังคงเปิดอยู่<br>3. สถานะคำขอไม่เปลี่ยน | High | System Test |

</details>
