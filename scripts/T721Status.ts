import fs from "fs";
import path from "path";
import { network } from "hardhat";
import dotenv from "dotenv-flow";
dotenv.config();
const { ethers } = await network.connect();

async function main() {
    // 이더리움 계정
    const sender = (await ethers.getSigners())[0];
    // 네트워크 정보 가져오기
    const net = await ethers.provider.getNetwork();
    // 컨트랙트 어드레스 가져오기
    const filePath = path.resolve(
    process.cwd(),
        `ignition/deployments/chain-${net.chainId}/deployed_addresses.json`
    );
    const deployAddress = JSON.parse(fs.readFileSync(filePath, 'utf-8'));
    const addr = deployAddress["Lucky721Module#Lucky721"]!;
    // 같은 이름의 컨트랙트가 여러 개라면 "contracts/Lucky721.sol:Lucky721"로 풀네임 사용 가능
    const nft = await ethers.getContractAt("Lucky721", addr);
    console.log("sender: ", sender);
    console.log("balanceOf: ", await nft.balanceOf(sender));
    console.log("ownerOf tokenId 0:", await nft.ownerOf(0));
}

main().then().catch(err => console.log(err));
