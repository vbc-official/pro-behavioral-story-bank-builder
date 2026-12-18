import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
  "id": "479",
  "slug": "pro-behavioral-story-bank-builder",
  "title": "Building a Reusable STAR Behavioral Interview Story Bank",
  "description": "Constructs a versatile, high-impact behavioral interview story bank using the STAR+L framework so candidates can answer leadership, conflict, and failure questions authentically.",
  "category": "Career, Productivity & Creator",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Career History & Key Projects",
      "detail": "Summary of 5-8 notable projects, incidents, launches, or team challenges from the past 3-5 years."
    },
    {
      "field": "Target Role & Seniority",
      "detail": "Role title and level to calibrate expected scope (individual execution vs. cross-team influence)."
    },
    {
      "field": "Target Company Values (Optional)",
      "detail": "Specific leadership principles or competencies emphasized by the target employer."
    },
    {
      "field": "Challenging Themes",
      "detail": "Specific question types the candidate struggles with (e.g., conflict with a manager, missed deadline, ambiguity)."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Select 6-8 High-Leverage Anchor Stories",
      "actions": [
        "Audit career history to pick diverse situations covering: Big Win, Major Failure, Conflict/Disagreement, Ambiguity, Tight Deadline, and Mentorship/Influence.",
        "Ensure at least half of the stories come from the most recent 2-3 years."
      ]
    },
    {
      "stepTitle": "Draft Each Story in STAR+L Format",
      "actions": [
        "Write concise Situation and Task context (2-3 sentences max) establishing stakes and constraints.",
        "Detail 3-4 concrete personal Actions explaining why you chose that path over alternatives.",
        "Quantify the Result and add a sharp Learning/Takeaway showing growth."
      ]
    },
    {
      "stepTitle": "Build the Story-to-Competency Matrix",
      "actions": [
        "Map each anchor story to 3-4 common behavioral competencies (Ownership, Collaboration, Customer Focus, Adaptability).",
        "Identify any competency gaps where a new story needs to be recalled and drafted."
      ]
    },
    {
      "stepTitle": "Compress for Spoken Delivery & Follow-Up Probes",
      "actions": [
        "Trim each story to a 90-second headline version plus deeper detail bullets ready for interviewer follow-up questions.",
        "Prepare 'What would you do differently today?' answers for every story."
      ]
    },
    {
      "stepTitle": "Run Rehearsal & Anti-Ramble Checks",
      "actions": [
        "Test each story aloud with a 2.5-minute timer to verify natural pacing and clear signposting.",
        "Eliminate jargon or internal acronyms that an outside interviewer would not understand."
      ]
    }
  ],
  "rules": [
    "STAR+L Pacing Formula: Situation (10%) + Task (10%) + Action (55%) + Result (15%) + Learning (10%).",
    "6-Story Minimum Coverage: 1) Proud Achievement, 2) Costly Mistake/Failure, 3) Peer/Stakeholder Conflict, 4) High Ambiguity, 5) Tight Deadline/Trade-off, 6) Influence Without Authority.",
    "Active Pronoun Rule: Replace 'We decided' with 'I proposed X, aligned with Y, and executed Z' wherever accurate."
  ],
  "pitfalls": [
    "Spending 2 minutes explaining background architecture before getting to what you actually did.",
    "Giving a fake-humble failure story ('I worked too hard') instead of a real mistake with real lessons.",
    "Using the exact same story three times in a single interview loop.",
    "Reading scripts verbatim instead of speaking from 4-5 memorized bullet anchors."
  ],
  "checklist": [
    "6-8 complete STAR+L stories formatted for quick pre-interview review.",
    "Story-to-Competency mapping matrix covering major behavioral themes.",
    "90-second spoken summary hooks and anticipated follow-up probe responses.",
    "List of 5 thoughtful reverse-interview questions to ask hiring managers."
  ]
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
