# Azure VM Terraform 配置

這個 Terraform 配置用於在 Azure 上快速部署虛擬機器，支援 Linux 和 Windows 系統。

## 架構

```
┌─────────────────────────────────────────────────────────────┐
│                    Resource Group                           │
│  ┌─────────────────┐  ┌─────────────────┐                  │
│  │   Virtual       │  │   Public IP     │                  │
│  │   Network       │  │   (Optional)    │                  │
│  │                 │  └─────────────────┘                  │
│  │  ┌───────────┐  │                                       │
│  │  │  Subnet   │  │  ┌─────────────────┐                  │
│  │  │           │  │  │  Network        │                  │
│  │  └───────────┘  │  │  Security       │                  │
│  └─────────────────┘  │  Group          │                  │
│                       └─────────────────┘                  │
│           │                      │                         │
│           └──────┬──────────────┘                         │
│                  │                                         │
│         ┌─────────────────┐                                │
│         │   Network       │                                │
│         │   Interface     │                                │
│         └─────────────────┘                                │
│                  │                                         │
│         ┌─────────────────┐  ┌─────────────────┐          │
│         │  Virtual        │  │  Data Disks     │          │
│         │  Machine        │  │  (Optional)     │          │
│         └─────────────────┘  └─────────────────┘          │
└─────────────────────────────────────────────────────────────┘
```

## 文件結構

```
.
├── main.tf           # 主要資源定義
├── variables.tf      # 變數定義
├── outputs.tf        # 輸出定義  
├── terraform.tfvars  # 變數值設定
└── README.md         # 說明文件
```

### 文件用途

- **main.tf**: 定義所有 Azure 資源，包括 VM、網路、安全群組等
- **variables.tf**: 定義可自訂的變數，包括 VM 規格、磁碟設定等
- **outputs.tf**: 定義部署後的輸出資訊，如 IP 位址、連線指令等
- **terraform.tfvars**: 設定實際的變數值

## 功能特點

✅ 支援 Linux (Ubuntu) 和 Windows Server  
✅ 可自訂 VM 規格和磁碟大小  
✅ 支援多個資料磁碟  
✅ 可選擇是否建立公用 IP  
✅ 預設全開放安全群組 (測試用)  
✅ 支援密碼驗證 (SSH Key 可選)  

## 使用方式

### 1. 前置準備

```bash
# 安裝並登入 Azure CLI
az login

# 確認訂閱
az account show
```

### 2. 設定變數

```bash
# 複製範例變數檔案
cp terraform.tfvars.example terraform.tfvars

# 編輯變數設定
vim terraform.tfvars
```

### 3. 部署

```bash
# 初始化
terraform init

# 檢查配置
terraform validate

# 預覽變更
terraform plan

# 部署
terraform apply
```

### 4. 連線

部署完成後，使用輸出的連線資訊：

**Linux VM:**
```bash
ssh azureuser@<public_ip>
```

**Windows VM:**
使用 RDP 連線到公用 IP

### 5. 清理資源

```bash
terraform destroy
```

## 主要變數說明

| 變數名稱 | 類型 | 預設值 | 說明 |
|---------|------|-------|------|
| `vm_size` | string | "Standard_B2s" | VM 規格 |
| `os_type` | string | "Linux" | 作業系統類型 |
| `os_disk_size_gb` | number | 30 | OS 磁碟大小 (GB) |
| `data_disks` | list | [] | 資料磁碟列表 |
| `create_public_ip` | bool | true | 是否建立公用 IP |

## 注意事項

⚠️ **安全警告**: 此配置的網路安全群組為全開放設定，僅適用於測試環境  
⚠️ **成本考量**: 記得在測試完成後執行 `terraform destroy` 清理資源  
⚠️ **密碼安全**: 請使用強密碼，避免在版本控制中提交密碼  

## 支援的 VM 規格

- **B 系列**: Standard_B1s, Standard_B2s, Standard_B4ms (突發型)
- **D 系列**: Standard_D2s_v3, Standard_D4s_v3 (通用型)
- **更多規格**: 可參考 [Azure VM 大小文件](https://docs.microsoft.com/zh-tw/azure/virtual-machines/sizes)

## 故障排除

**常見問題:**

1. **Terraform 未安裝**: 使用 `brew install terraform` 安裝
2. **Azure CLI 未登入**: 執行 `az login`
3. **權限不足**: 確認 Azure 帳戶有足夠權限建立資源
4. **配額限制**: 檢查 Azure 訂閱的 VM 配額限制