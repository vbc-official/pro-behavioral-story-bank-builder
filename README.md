# Building a Reusable STAR Behavioral Interview Story Bank (Xây dựng kho câu chuyện phỏng vấn hành vi theo khung STAR tái sử dụng)

> **Category / Danh mục:** Career, Productivity & Creator | **Repository:** `vbc-official/pro-behavioral-story-bank-builder` | **License:** MIT

- **EN:** Constructs a versatile, high-impact behavioral interview story bank using the STAR+L framework so candidates can answer leadership, conflict, and failure questions authentically.
- **VI:** **Xây dựng kho câu chuyện phỏng vấn hành vi theo khung STAR tái sử dụng** - Kiến tạo ngân hàng câu chuyện phỏng vấn hành vi đa năng theo khung STAR+L giúp ứng viên trả lời thuyết phục và chân thực các câu hỏi về lãnh đạo, xung đột và thất bại.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Building a Reusable STAR Behavioral Interview Story Bank** (**Xây dựng kho câu chuyện phỏng vấn hành vi theo khung STAR tái sử dụng**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Preparing for behavioral, leadership principles, or hiring-manager rounds at any seniority level.
- Organizing scattered career memories into 6-10 reusable, deeply detailed stories.
- Practicing concise 2-to-3-minute spoken delivery without rambling or losing the punchline.
- Mapping personal stories to specific company values (e.g., Ownership, Bias for Action, Disagree and Commit).

**Sample Prompts (EN / VI):**
- *"Use `pro-behavioral-story-bank-builder` to execute Building a Reusable STAR Behavioral Interview Story Bank for my current project."*
- *"Áp dụng skill `pro-behavioral-story-bank-builder` (Xây dựng kho câu chuyện phỏng vấn hành vi theo khung STAR tái sử dụng) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Building a Reusable STAR Behavioral Interview Story Bank."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- One Story, Multiple Angles: A well-crafted project story can answer conflict, ambiguity, ownership, and impact prompts.
- Proportionate Pacing: Spend 15% on Situation/Task, 60% on your specific Actions, and 25% on Results + Learnings.
- I Over We: Clearly distinguish your individual decisions and contributions from the broader team's work.
- Vulnerable Accountability: Failure stories must own the mistake directly without blaming teammates or external luck.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Career History & Key Projects** | Summary of 5-8 notable projects, incidents, launches, or team challenges from the past 3-5 years. |
| **Target Role & Seniority** | Role title and level to calibrate expected scope (individual execution vs. cross-team influence). |
| **Target Company Values (Optional)** | Specific leadership principles or competencies emphasized by the target employer. |
| **Challenging Themes** | Specific question types the candidate struggles with (e.g., conflict with a manager, missed deadline, ambiguity). |

**Sample JSON Payload (`input.json`):**
```json
{
  "Career History & Key Projects": "<Summary of 5-8 notable projects, incidents, laun>",
  "Target Role & Seniority": "<Role title and level to calibrate expected scope>",
  "Target Company Values (Optional)": "<Specific leadership principles or competencies e>",
  "Challenging Themes": "<Specific question types the candidate struggles >"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Select 6-8 High-Leverage Anchor Stories
  - Audit career history to pick diverse situations covering: Big Win, Major Failure, Conflict/Disagreement, Ambiguity, Tight Deadline, and Mentorship/Influence.
  - Ensure at least half of the stories come from the most recent 2-3 years.

### Step 2: Draft Each Story in STAR+L Format
  - Write concise Situation and Task context (2-3 sentences max) establishing stakes and constraints.
  - Detail 3-4 concrete personal Actions explaining why you chose that path over alternatives.
  - Quantify the Result and add a sharp Learning/Takeaway showing growth.

### Step 3: Build the Story-to-Competency Matrix
  - Map each anchor story to 3-4 common behavioral competencies (Ownership, Collaboration, Customer Focus, Adaptability).
  - Identify any competency gaps where a new story needs to be recalled and drafted.

### Step 4: Compress for Spoken Delivery & Follow-Up Probes
  - Trim each story to a 90-second headline version plus deeper detail bullets ready for interviewer follow-up questions.
  - Prepare 'What would you do differently today?' answers for every story.

### Step 5: Run Rehearsal & Anti-Ramble Checks
  - Test each story aloud with a 2.5-minute timer to verify natural pacing and clear signposting.
  - Eliminate jargon or internal acronyms that an outside interviewer would not understand.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- STAR+L Pacing Formula: Situation (10%) + Task (10%) + Action (55%) + Result (15%) + Learning (10%).
- 6-Story Minimum Coverage: 1) Proud Achievement, 2) Costly Mistake/Failure, 3) Peer/Stakeholder Conflict, 4) High Ambiguity, 5) Tight Deadline/Trade-off, 6) Influence Without Authority.
- Active Pronoun Rule: Replace 'We decided' with 'I proposed X, aligned with Y, and executed Z' wherever accurate.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Spending 2 minutes explaining background architecture before getting to what you actually did.
- [!] Giving a fake-humble failure story ('I worked too hard') instead of a real mistake with real lessons.
- [!] Using the exact same story three times in a single interview loop.
- [!] Reading scripts verbatim instead of speaking from 4-5 memorized bullet anchors.

### Verification Checklist
- [ ] 6-8 complete STAR+L stories formatted for quick pre-interview review.
- [ ] Story-to-Competency mapping matrix covering major behavioral themes.
- [ ] 90-second spoken summary hooks and anticipated follow-up probe responses.
- [ ] List of 5 thoughtful reverse-interview questions to ask hiring managers.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/pro-behavioral-story-bank-builder.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\pro-behavioral-story-bank-builder` (Windows) or `~/.gemini/config/plugins/pro-behavioral-story-bank-builder` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/pro-behavioral-story-bank-builder/` into `.agents/skills/pro-behavioral-story-bank-builder` or `.claude/skills/pro-behavioral-story-bank-builder`.

### Repository Layout / Cấu trúc tệp
```text
pro-behavioral-story-bank-builder/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/pro-behavioral-story-bank-builder/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
