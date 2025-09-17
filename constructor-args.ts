import dotenv from 'dotenv-flow';
import { ethers } from 'ethers';
dotenv.config();

const privateKey = process.env.SEPOLIA_PRIVATE_KEY!;

const address = ethers.computeAddress(privateKey);

export default [address];
