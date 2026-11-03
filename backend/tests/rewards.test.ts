import { describe, expect, it } from 'vitest';
import { calculateSimulationReward } from '../src/modules/rewards/rewards.service.js';
describe('simulation rewards',()=>{it.each([[0,35,0,'Practice Again'],[1,45,1,'Keep Learning'],[2,65,1,'Curious Learner'],[3,85,2,'Great Explorer'],[4,105,3,'Brilliant Explorer'],[5,125,3,'Perfect Scientist']])('calculates the audited score %i reward',(score,xp,stars,badge)=>expect(calculateSimulationReward(score)).toEqual({xp,stars,badge}));it('rejects impossible scores',()=>expect(()=>calculateSimulationReward(6)).toThrow('Invalid score'));});
