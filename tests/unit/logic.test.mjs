import {test} from 'node:test';import assert from 'node:assert/strict';import {validatePurpose,getType,estimate,validateTransition,validateClaim,validateReportDate,validateClaimForStatus} from '../../app/logic.mjs';
test('Reject 2 and 201 characters',()=>{for(const n of [2,201])assert.throws(()=>validatePurpose('A'.repeat(n)));});
test('Accept 3, 4, 199 and 200 after trim',()=>{for(const n of [3,4,199,200])assert.equal(validatePurpose(' '+ 'A'.repeat(n)+' '),'A'.repeat(n));});
test('Reject blank and unsupported type',()=>{assert.throws(()=>validatePurpose('   '));assert.throws(()=>getType(999999));});
test('Compute dates across month and year',()=>{assert.equal(estimate('2026-12-30',2),'2027-01-01');assert.equal(estimate('2026-12-30',5),'2027-01-04');assert.equal(estimate('2026-12-30',3),'2027-01-02');});
test('Enforce forward status progression',()=>{assert.equal(validateTransition('Pending','Processing'),'Processing');assert.throws(()=>validateTransition('Pending','Claimed'));assert.throws(()=>validateTransition('Processing','Pending'));});
test('Claim date must be at or after estimate',()=>{assert.throws(()=>validateClaim('2026-12-08','2026-12-09'));assert.equal(validateClaim('2026-12-09','2026-12-09'),'2026-12-09');assert.throws(()=>validateClaim('2026-02-30','2026-02-01'));});

test("DEF-002 rejects absent and impossible report dates",()=>{for(const v of [null,"","2026-02-30"])assert.throws(()=>validateReportDate(v));assert.equal(validateReportDate("2026-12-08"),"2026-12-08");});
test("DEF-003 requires claim date for ready and claimed",()=>{for(const s of ["Ready for Claiming","Claimed"]) {assert.throws(()=>validateClaimForStatus("","2026-12-10",s));assert.equal(validateClaimForStatus("2026-12-10","2026-12-10",s),"2026-12-10");}assert.equal(validateClaimForStatus("","2026-12-10","Processing"),null);});
