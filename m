Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796223191;
	b=Bmb3+l2uL2LRpvg6wRT2DOsYG+hcPq1p5Mw36TeS0XH0M5qz7zVVhlZ3v/ySqwZqz4tS
	 qrTaL1TEccgbpQDZyJ712vpfPCvmltdrH6M54SiNAq6bBGs4BvZzEIgtDeMThrhMvRTCP
	 zhGaSNe0TZ3ipUhxAC7GekwhoLDuYPqjEujpjLf6Ctz2J4hSr2BBwmADyidWYcM+Me5rX
	 r7Hp5U+bxvRwH+vNHC89TS3DDwbyTpa8B/lCKda1/IW9Uf/VKIiWAh8Q0DJiPS/gWjiMr
	 JkMDPZXiME92ywbWSExDmS3+3mi+0uhv70VdFRWjyguisy1TL+c+T9Hn+Wmgg/Xid/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223191;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:CC:
	 X-Mailer:X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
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
	bh=YrgRtf9nyrljao80bQFSGGyUCylZiug3iZTRXiyiejs=;
	b=eoVVIM9newKOrgQ7ZUT8mr1SICFWIK5uTnnTTACOFHJf58qV3fC3JOKpz9qQEoZ3v5I+
	 TG4i3z0lZDqDdoHuM3CJT/bvUqSlY6MSV4e6QV6hNQcuaoSRAHISx3+KCFJS6+rjUX2pG
	 ea002HS8bIci8s5wzBCee80gQpdmEwQo0xe/rZSvAXguYS6zcqpKlY0w6FcNiDlpm28R8
	 RssmM72FdzDbAQUaBAc5ZfW6gtrjD5KRVtBmSIkFQvlFfi+qbPcPyrvuggicDvvu2d/Fs
	 i/hRUXlgV22RFhDOu3rNVIsDwxEDl1ewP9q3wDLYqeI5HRGYPAjcaud6LIELgo9RlVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="n0kZ+dV/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.63
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013063.outbound.protection.outlook.com [40.93.196.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EDE2606A322
	for <linux-tegra@vger.kernel.org>; Wed,  2 Dec 2026 14:53:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EDE2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=n0kZ+dV/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=skfusVr4DNGNmyN07tiLzWJ8vbU288UO15CR5OnM5bPaMduVtTDTNq9b1zPiEyxqbnRodjfyuYKfW+VFUbTYpsSDFCmJ0tsLrnUaSNyTQv2jRXgfZ9E/QJGNvjdH/UD8/uZlbRg/lZ86WF9g7sDeR5zI1CzY4A7cFNnivwW2Ff8iihwTc6Iz6jFbVt0Qw+pIGWqf2PivIGPFVXUAy8k3/sHK2PJBH4eG4Yuy4JnxjrgYYld5Zof6+jpSArdLZF2PQ749PWgw5L1Jq0M70VsAnUzUep2pSiPxZVCp3pXvPD0lw65R5Cz+0Q+feJAa3Eh7HhSZIvE2OPAxlZNaiVhdKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YrgRtf9nyrljao80bQFSGGyUCylZiug3iZTRXiyiejs=;
 b=PumzwvPI3NzRnAGRk6hbj90I4K+V0tjHKyXcSRmgSGaODI4gV+zoIychlQu2rvFzlsoDKG36/Rap88L6Rv7Ki1zanUkq4BEtscFvqJmYBJsP77dei9l6hxZHzxKKE4AZ+p9gdC30/KqPRsrGm2IUvsPmKepVWIkqKT9NWb9erYW00ymJIglXLbK19mWH2Q++V40XyjX4LQxSZVJRZ3BLCpwWHF8AqKHhrJgeu44/zLZ7YwyWsCYGcRoxmwRsCm+3Xy14HUJ8VoQpXQ+Ibn4mpqfVKnga1kDK53OFeh0dR7T+uw13nrJipvmf2nRJVH/Rl0O16ruczjruRoGQBn2T0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=lists.infradead.org
 smtp.mailfrom=nvidia.com; dmarc=pass (p=reject sp=reject pct=100) action=none
 header.from=nvidia.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YrgRtf9nyrljao80bQFSGGyUCylZiug3iZTRXiyiejs=;
 b=n0kZ+dV/W/aHlCPnYsPO7AiIwDPYyVvYC/3l4SKuIB3r0Dy9zDiCa7VKts0joAyhXYQARDpaAX6oRBWVrMqKkZPLhevFiSPFYkemlGtPZin9ZS+TdePc1hwubF7Ugk/QY7EqeN8nLyWHXown8cFc7qYSjiRZCQaAW3j0LjPU2HiH/0Rjbc7UsmVUWeUwalg7z6ujeHbARy7szvVfqtbLCe8tuXZ5bDkaEPolFJK0oqMS01wZ3EA9GCZ5cEkDXTfM+q4hrUAeORa2JbEjJY4LtTNQS53Ghiaby2pA9phruYKqXSmUV+S5YYSldQP3NUw9YYDdicAjZU9MPrcMRdNrIA==
Received: from BLAPR03CA0029.namprd03.prod.outlook.com (2603:10b6:208:32b::34)
 by CH3PR12MB9283.namprd12.prod.outlook.com (2603:10b6:610:1cd::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 14:53:05 +0000
Received: from BN6PEPF00000076.namprd03.prod.outlook.com
 (2603:10b6:208:32b:cafe::4a) by BLAPR03CA0029.outlook.office365.com
 (2603:10b6:208:32b::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 14:53:03 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BN6PEPF00000076.mail.protection.outlook.com (10.167.248.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 14:53:02 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 06:52:41 -0800
Received: from [127.0.1.1] (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 06:52:39 -0800
From: Jon Hunter <jonathanh@nvidia.com>
Date: Wed, 2 Dec 2026 14:52:17 +0000
Subject: [PATCH v2 1/2] soc/tegra: fuse: Add USB fuse calibration registers
 for Tegra264
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261202-tegra-phy-tegra264-v2-1-2ef15ed73f2c@nvidia.com>
References: <20261202-tegra-phy-tegra264-v2-0-2ef15ed73f2c@nvidia.com>
In-Reply-To: <20261202-tegra-phy-tegra264-v2-0-2ef15ed73f2c@nvidia.com>
To: Thierry Reding <thierry.reding@kernel.org>, JC Kuo <jckuo@nvidia.com>,
	Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>
CC: <linux-tegra@vger.kernel.org>, <linux-phy@lists.infradead.org>, Jon Hunter
	<jonathanh@nvidia.com>, Wayne Chang <waynec@nvidia.com>
X-Mailer: b4 0.16.1-dev
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN6PEPF00000076:EE_|CH3PR12MB9283:EE_
X-MS-Office365-Filtering-Correlation-Id: cff41f44-6c7d-4090-a3f5-08df5083f742
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|23010399003|36860700016|1800799024|11063799006|22082099003|18002099003|10067099003|260925021311599003|56012099006|260925021911599003|260925022911599003|261102123227099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	JuZBeHQLBDZ27Ez2DQRwxVkxx0XYHaAXmYotsubqZNHf2HdSsS/fSJP9mq7EnWIYX1SXe7BUYJDIxLhXDXkPjWWPlhCfOaSRNwdS7S4F4mDwV9HsMvgDq4F42rT16USsGpkkHmSd5XNzPO82zAkDQpgdwBph5Wez1M3TB2tfrhGXxv1tY/CWXn/oYPad//xMOFBPVU0Sco5xGQZ6N47FYbRj6ulwQt+7LGqjk0/ueXOWmfCsnYATDqee4ASEaRDYvbTM+phXA87WE3KD8ROPjowigJqoJLwYeQsdqUTn2GpMWeRGh+Wxetlv4vCgpqMJjDRQcN2iYpxnj7TeM6KE1S6DgeVGtuTwmA0cRABD3AygXf6L9sRWTUpxN3J2h9y+c8PzNraeFQOGWwZz0xEiL8mm87XjcujCBmUDwVZSTUCX1fc7sx7oxipkPCcljy56woNv1BiNibHoz3EA7EsDC+sCiSr7ZVu5d5JQ+ImrjbU5PGsehywNgS/MZelbaeeI0ahi4e7cwcjWSnlQwTA8SCjJLnd4hM886VwYmVjFDZvu0X/I1ZHBWpWEoxoZ5+tMUhgmvBYgCRY3Tx12l25to8rEWSVxRDONNlCRHHHjdq92A0ekcJl0bWUNbtG/8sQfx9DJrej8a2MPhEkC84RZVYKbDHDXvzuvwoxLA5X5FkLJWfFHTobhiUslWiMDkQzKMZ41JJxjLw3XHHc0+IKx9A==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(376014)(23010399003)(36860700016)(1800799024)(11063799006)(22082099003)(18002099003)(10067099003)(260925021311599003)(56012099006)(260925021911599003)(260925022911599003)(261102123227099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	OcT4XdtSlhkMcsYIj/c6sFJZiKvLWFVlPjNPdyEgLkRTw+hVlt1mru7CctGZzv9dfxV9LjQP8GuT+hNN3aRKup5zHHZ5oYt+OIjEjNR7zbTQANhqVoQoG/AYtBZZtNWMU0n/PDZ9d/tN1cGdgc+CGDxAUbPvXrLbT8WGFugF7dmadpAtgfRpwjgAVi7pHhU27txLYDI66R0UYYUDumw3zROIGP6r6ykC2+SEB/1VcSaz8PZfQcbD+4zouQDdYEWkiVUqWLt+9ob3feb8WvBAZToecRVon4E2zO9g5vSCxApNo27arqDFVkq3kIODpInRW44FyFGVEH72g8DV8AkbkuTA6biMGSEqO8daIG80Na/rAyjpMeXTNch3+iPB8Aq+wmoOW/vxZgKIitfCKJeZvuxMKhq1YQnMMqbCXkhQTzHrxqytM4H+hg7tJJ/aLcVB
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 14:53:02.7370
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cff41f44-6c7d-4090-a3f5-08df5083f742
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN6PEPF00000076.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9283

From: Wayne Chang <waynec@nvidia.com>

Add definitions for the FUSE_USB_CALIB_EXT2 and FUSE_USB_CALIB_EXT3
registers which are used for USB calibration on the Tegra264 device.

Signed-off-by: Wayne Chang <waynec@nvidia.com>
Signed-off-by: Jon Hunter <jonathanh@nvidia.com>
---
 include/soc/tegra/fuse.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/soc/tegra/fuse.h b/include/soc/tegra/fuse.h
index 14822f981fec..5063707839dd 100644
--- a/include/soc/tegra/fuse.h
+++ b/include/soc/tegra/fuse.h
@@ -23,6 +23,8 @@
 #define TEGRA_FUSE_SKU_CALIB_0	0xf0
 #define TEGRA30_FUSE_SATA_CALIB	0x124
 #define TEGRA_FUSE_USB_CALIB_EXT_0 0x250
+#define TEGRA_FUSE_USB_CALIB_EXT2_0 0x2ec
+#define TEGRA_FUSE_USB_CALIB_EXT3_0 0x3bc
 
 #ifndef __ASSEMBLER__
 

-- 
2.43.0

