export const statuses=['Pending','Processing','Ready for Claiming','Claimed'];
export const types=[{id:1,name:'Enrollment Certificate',processing_days:2},{id:2,name:'Transcript',processing_days:5},{id:3,name:'Good Moral Certificate',processing_days:3}];
export function validatePurpose(v){if(typeof v!=='string'||v.trim().length<3||v.trim().length>200)throw Error('Purpose must contain 3–200 characters after trimming.');return v.trim();}
export function getType(id){const t=types.find(t=>t.id===Number(id));if(!t)throw Error('Select a supported document type.');return t;}
export function estimate(d,n){const x=new Date(d+'T00:00:00Z');x.setUTCDate(x.getUTCDate()+n);return x.toISOString().slice(0,10);}
export function today(){return new Intl.DateTimeFormat('en-CA',{timeZone:'Asia/Manila',year:'numeric',month:'2-digit',day:'2-digit'}).format(new Date());}
export function validateTransition(old,next){if(!statuses.includes(next)||!(next===old||statuses.indexOf(next)===statuses.indexOf(old)+1))throw Error('Status must advance one step; no skips or reversals.');return next;}
export function validateClaim(value,estimated){if(value===null||value==='')return null;if(typeof value!=='string'||!/^\d{4}-\d{2}-\d{2}$/.test(value)||!Number.isFinite(Date.parse(value))||new Date(value).toISOString().slice(0,10)!==value||value<estimated)throw Error('Claim date must be on or after the estimated date.');return value;}

export function validateReportDate(value){if(typeof value!=="string"||!/^\d{4}-\d{2}-\d{2}$/.test(value)||!Number.isFinite(Date.parse(value))||new Date(value).toISOString().slice(0,10)!==value)throw Error("Select a valid creation date.");return value;}
export function validateClaimForStatus(value,estimated,status){const claim=validateClaim(value,estimated);if(["Ready for Claiming","Claimed"].includes(status)&&!claim)throw Error("Claim date is required for Ready for Claiming or Claimed status.");return claim;}
