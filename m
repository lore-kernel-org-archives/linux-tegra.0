Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796792802;
	b=Lf4SwHJATA4VlmDNdtXASlEFS0wOfcT5UZb0GMygKbKv5kklKSHFux+6MkQF9XHlDs9Z
	 YC5qTaN2N4B9x27MdPQ6gfTSOw83eBD+wu2Xm3gd1SqBdBoO052oq11+zBNlnVk6FDMhH
	 vVYLZ0vrfAH6FZydscym/HXAgwWuouKafVHzxiCvLyzeJLHc0ScQ4mO3D1DcDz76Mb8RL
	 jBtcCXraNXgzD61bMayC3VAgJKoOEMhxETRDPMzapKbiR77MctwtzVOgy9eBkpywapSan
	 3EnYkeTwKzZjJKQZcpKSlgAqZjbVxRfpM4ggGWRdbnp6VPLUNMENdWSumoTz1qSMfZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796792802;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-NV-OnPremToCloud:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ddEgDhk0PfyA7tjq9skOQfo1YcmTOdzHyGn46yHvGP8=;
	b=uyQW2R2/AuseIYQ/f2ehgtCn8i4IFmbivC3sJ2WIDH1fmRMS2V/AbJaSRJF8ZQWSGrEL
	 +JQtQGlS/z/lWl5h7kbLHcptHxUXZ0AqgWi9zH2XX/iU0whXoQ7H3Wiu2yN1qQ3wevaqj
	 BzxXAP8nf6Tl4vBLQbrAtHbEoYKZ4sIt4IpGMEhVBa8HdHin87AwsFUWB/NGbDsPPdlYl
	 6V+pWcpjPTb2MSYg8pMXPNoZMx1tyirhleJvFcewNWemKpt449O9GW96wNuUDMIpqEtVv
	 2IlGvbyQoGLFeT8E7KUYYbKqZdujOr/WyT2QTSr/J5r+x4r2r7B1cb6ZyJmDLgQ+DDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DpmiGWj3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.36
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012036.outbound.protection.outlook.com [52.101.48.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5DFC606A31D;
	Wed,  9 Dec 2026 05:06:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5DFC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DpmiGWj3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PkHHaz7agSL+wFuDQ3RkMZV4UHEtWsOHzHYupVM3mlTu2jxo/GhB3/+T9xwEBcw47GuT+DFqT++0Dnew7QnJ4d/8g9t+bbD8IlrB2ClO5X2HE5lDI/9yi2ABHEZHn1x5XBrbOU79t3zzUwRZGk7/Wss/1q3O7CiaprD1VooBbxi3+C/AmUmhpZxGOHkYRi29hDUkI+JcbPJhWf1aTl2UqdzKLtgQpKUo6/B/5meArVFNQZtzheSIZ6Nrh2w3/1lYNSSB7ctKZrqIqi3HV86b+7nthrm7sH0/e/OnicHE31ygzA5L4HAkaeIms3XDFG6jKznpDW+QdbeFFmnmoIJ7Lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ddEgDhk0PfyA7tjq9skOQfo1YcmTOdzHyGn46yHvGP8=;
 b=Wzk4t+1ZSWe+weDVR3/LHWkx4qbgKpQ6LItPymgkd4nDDKB+e7yNi1gxhvFGlyckQAycf6VPsVsghJij2JoOvPz8ENY8LX3C67o3KeuZxmWryMsfaZRB3ozqwEhC+VMTEkvUpnPNeW56vgah5Jtu8B0zEwdvk36hsR1EuWeVTcqAMgOQhWnCnDIattzcTgBnaVzBJoD+G5KextvXEzdckOxyVTAUeiPxR74liHC4cFboe22sGvsXQBMc30u25/HZUjDoDdcfqu+MumlQwFtahEWQ2NmmwrwGxLjFTn5fujSSQl3nAJjrGybvQsaWfb9mZSTYv2x8UjIWKJtKtlezQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=163.com smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ddEgDhk0PfyA7tjq9skOQfo1YcmTOdzHyGn46yHvGP8=;
 b=DpmiGWj3/9bU7CNfe5tGKfhs/E1E9+/j4KYRvSZGQTO1hHWJj/QTuaJQZL7JH3IGTAonMnmbTeKFVq7q12Qv9e4QvTxXr7ZGKNZlguhXfV4JRWTt+w/yzUhXKwS6EeI1XJ8Lv8g/okKChCldsqb+Jlin5JI5mKcox2I6JAQgzUGg1uphBqffQQTFkzCihvVo6fDkNtNrQUciozt1clUw2XXanM9LISo7U0LCemJ9F/0ZfciQT9UD7Q2hjDNApznUKZmG+0Wtrj/OHIXaSVqQmXXv9C65UHtHD8qJTX0I7YfflsU9CM7VJODrk7fzwxU/lE1NPtZfQ8IMZrYwIix4DQ==
Received: from BY3PR05CA0052.namprd05.prod.outlook.com (2603:10b6:a03:39b::27)
 by SJ0PR12MB6807.namprd12.prod.outlook.com (2603:10b6:a03:479::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 05:06:37 +0000
Received: from PH1PEPF00062F2D.namprd03.prod.outlook.com
 (2603:10b6:a03:39b:cafe::aa) by BY3PR05CA0052.outlook.office365.com
 (2603:10b6:a03:39b::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.0 via Frontend Transport; Wed, 9
 Dec 2026 05:06:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 PH1PEPF00062F2D.mail.protection.outlook.com (10.167.243.134) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 05:06:37 +0000
Received: from rnnvmail203.nvidia.com (10.129.68.9) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 21:06:19 -0800
Received: from rnnvmail201.nvidia.com (10.129.68.8) by rnnvmail203.nvidia.com
 (10.129.68.9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 21:06:19 -0800
Received: from build-akhilrajeev-noble-20260927.internal (10.127.8.11) by
 mail.nvidia.com (10.129.68.8) with Microsoft SMTP Server id 15.2.2562.57 via
 Frontend Transport; Tue, 8 Dec 2026 21:06:15 -0800
From: Akhil R <akhilrajeev@nvidia.com>
To: <fuwh1120@163.com>
CC: <Frank.Li@kernel.org>, <akhilrajeev@nvidia.com>,
	<dmaengine@vger.kernel.org>, <ldewangan@nvidia.com>,
	<linux-tegra@vger.kernel.org>, <pkunapuli@nvidia.com>, <rgumasta@nvidia.com>,
	<thierry.reding@kernel.org>, <treding@nvidia.com>, <vkoul@kernel.org>
Subject: [PATCH] dmaengine: tegra186: Reserve cyclic DMA slave ID after descriptor allocation
Date: Wed, 9 Dec 2026 05:06:07 +0000
Message-ID: <20261209050607.296512-1-akhilrajeev@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208150736.1068614-1-fuwh1120@163.com>
References: <20261208150736.1068614-1-fuwh1120@163.com>
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F2D:EE_|SJ0PR12MB6807:EE_
X-MS-Office365-Filtering-Correlation-Id: e4f2c1f8-e095-42b6-28fb-08df55b233e5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|82310400026|23010399003|376014|18002099003|22082099003|10067099003|56012099006|261022105027099003|261026140227099003|261021123027099003|261021121427099003|261028144727099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	n3ficM4cb36dOwUJFuhvoS8D6wXW03momcOgXeGwSsrHnInvV5ZJy9mOssu/zaRKOY3GGouyy3kiizJ1/gpolwDuLUOl3txggn0hjqgwWC8OPq4LOnz5LI8EXcxIdJdIOd3EeszcrB4nhNmwBb3tSCNU+/2lRrgs/5MDO2B277WTcowgxd67XAUTQhW+D0fcucFIY1rq1xTQWRN9xPHTYH9c8Uk56ci5FJsJMh4gVX+yRFRtoFOdh7qAZ78rwAoloK7MR9q8zUtT0I8/4OKcwCqk1pInYkVnYpz9s/pMbmhQZcMfNAY8YTpjDEQTGQLNfebr/gqf+re/xfkcVh537Ota9YYRl1wm4rHeHdfa2fyYhyia6EP28lVESkWCSAZMPRwk+feQ+ZgI6HvNiIR1GtpGHu9LV+5RgnfH/5nnmnggTHIc1LtqQAuP3pEbFBT7lU3OiPl/asJ3uwQLJ1UGWEi8VAi++T0D/f31K3D68iUpj3/ApI4GZlx23k0o44x8ZA7+qTbb0sWMVlxPKSdcPaf6Sn9paH+/RIcrkpQxiTTFmyxYzrGBbOmI+KghVsNvGhHrDqlIwKDPaX9YNrel1213obgFm0LGoL87UB384/bTGItB660zAjETuleRwRU7cwn+xRadxfH1XjjEINe4Xm3DGR3fb1/Ti4j7DC3PZScCHWelpM66JrsWrRVcsWwquGoVYhT5vllm2ehGSvgXSw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261021123027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	cD6R1SjmjdDrVPsHlB7eTtrxR35PAcRUXzJh0LIyJmZybOyi8LOF3FtGHnKQmPFcQVm48B/lg/rsVg7BC3D9wttVdZpf8G+AKUOB3zZeBh5SbXfnCEPXj4gOzU7Jc3tWgqEBIECANb9ei/W7qpVB9BHI61rKGvS+r17ynZG2vlALMGeuJIidDHIFDAVdt3+BKWRmjBSq5UIPbOHBl5qmJdKh552FZWX1oMnfk/TiSMhtmU1om8xomj6TqNKBvdtDj3QWndMcsPzB2tAFO1DFIb8wy0syVJJumbGBth+4TxUIhx8zlRd6OS5v2EcmJUrSeEnHHb7+bO479lBz6Yag5n39xFpuMR2KetvcVuu2LzU66YhnxJgF6hym54wnvxX2QJUFePl/Gj7He+g0HQ+0UH8k2nn7iK23qApyoopE5nB4FowKk8ClF+Rb8EmTo+pz
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 05:06:37.2100
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e4f2c1f8-e095-42b6-28fb-08df55b233e5
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH1PEPF00062F2D.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6807

On Tue,  8 Dec 2026 23:07:36 +0800 Wanhui Fu wrote:
> The cyclic DMA preparation path reserves a slave ID before validating
> the request and allocating the descriptor. Any of those failures leaves
> the ID reserved and prevents another preparation using it.
> 
> Reserve the ID after allocation succeeds and free the descriptor if the
> reservation fails.
> 
> Found it by self-developed static analysis tool and compile-test passed.
> 
> Fixes: ee17028009d4 ("dmaengine: tegra: Add tegra gpcdma driver")
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>

Reviewed-by: Akhil R <akhilrajeev@nvidia.com>

Best Regards,
Akhil

> ---
>  drivers/dma/tegra186-gpc-dma.c | 10 ++++++----
>  1 file changed, 6 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/dma/tegra186-gpc-dma.c b/drivers/dma/tegra186-gpc-dma.c
> index ec12b7288b43..a90f3ffce69f 100644
> --- a/drivers/dma/tegra186-gpc-dma.c
> +++ b/drivers/dma/tegra186-gpc-dma.c
> @@ -1156,10 +1156,6 @@ tegra_dma_prep_dma_cyclic(struct dma_chan *dc, dma_addr_t buf_addr, size_t buf_l
>  		return NULL;
>  	}
>  
> -	ret = tegra_dma_sid_reserve(tdc, direction);
> -	if (ret)
> -		return NULL;
> -
>  	/*
>  	 * We only support cycle transfer when buf_len is multiple of
>  	 * period_len.
> @@ -1223,6 +1219,12 @@ tegra_dma_prep_dma_cyclic(struct dma_chan *dc, dma_addr_t buf_addr, size_t buf_l
>  	dma_desc->sg_count = period_count;
>  	sg_req = dma_desc->sg_req;
>  
> +	ret = tegra_dma_sid_reserve(tdc, direction);
> +	if (ret) {
> +		kfree(dma_desc);
> +		return NULL;
> +	}
> +
>  	/* Split transfer equal to period size */
>  	for (i = 0; i < period_count; i++) {
>  		mmio_seq |= get_burst_size(tdc, burst_size, slave_bw, len);
> -- 
