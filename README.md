# Token Contracts
https://github.com/hardice501/token-contracts.git

### 프로젝트 세팅
패키지 설치
```
npm install
```
### 환경변수 설정
파일 복사 후 SEPOLIA_PRIVATE_KEY 값 세팅
```
# window
copy .env .env.local
# macOs, Linux
cp .env .env.local
```

### 테스트넷 실행
```
npx hardhat node
```

### 테스트 실행
```
npx hardhat test
```

### 컴파일
```
npx hardhat compile
```

### 배포
```
# 임베디드 네트워크
npx hardhat ignition deploy ignition/modules/Lucky20.ts
# 테스트 넷
npx hardhat ignition deploy ignition/modules/Lucky20.ts --network localhost
# sepolia
npx hardhat ignition deploy ignition/modules/Lucky20.ts --network sepolia
```

### 스크립트 실행
```
npx hardhat run scripts/T20Mint.ts --network localhost
```

### verify
```
# 배포된 컨트랙트 address 입력
npx hardhat verify --network sepolia --constructor-args-path constructor-args.ts 0x....
```
참여 노드 RPC url : https://chainlist.org/chain/11155111
