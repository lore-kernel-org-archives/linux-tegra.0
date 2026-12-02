Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796223196;
	b=cYBLaztohncxrLTIGMQh8wwfxDFiebPrUMSQOm0yNG1pl+Qgd95Y5C7qDmarQunfTy7v
	 JXm6qu1GIn/MAk4Nnq9S1lgOSD0aHtjA2NGxVb6Dq4vA5OKTToQneBC5nmnortSEt1tMl
	 SuMR/Mgmr/ySm9AuHOMPV1k1+Zat0ISROZeRiOZHZPCgfuPDxilcHmBghBYRltBEjql0j
	 hOcrUYGYipqTAE2rxzhFzIGeop52OMOBEwXwxqqqsOC/jmHfj6nmPiZDU9qI2F1ItBwli
	 3QuoyaY9IvnSK74/MyH048ZADkW0oNA2NMC3APPBlula1JFGr9QJRt3OtxV/XZK/D7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223196;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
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
	bh=nF1FiF4dajiEuxKqprrhcbrVFxgJRcd0gCbp+jytIPU=;
	b=3FyIkmW2+rpW3ojhtQ/OPSG4dH9uSIgFlTIGIiA9ofxGTaDCL3qdWPGsiMMmbSKdfcc3
	 Q5yxdjXS1m3v1OXsRAzpiVJcLLC5KNlhQlwyUxndO/v5c+uBGhacLNPiCYypVOoEpQlOC
	 jXBeIhF4toawgjionZtQL5srj+s9gfM0pEAE6kLQ+c1IfcLNMSVF+qcN1PkhMOfaSzgY5
	 zH8+1ynxxsffxaVzbD8SD5jP6/I+Hn3up/S7pLOeM37BfsdSylqS42MszW3+sgz2bznxT
	 YSQLoyW10VbSuGgOwFn9g5gHxz3D6nvYwNX3cQCQ7/cqGTcvZt9AuO1HrIOoucG/a6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="VBZJJ/g3";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.24
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010024.outbound.protection.outlook.com [52.101.46.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FBF9606A322
	for <linux-tegra@vger.kernel.org>; Wed,  2 Dec 2026 14:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FBF9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VBZJJ/g3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Jt/jcOv4ymkaQ3511i9ihAVYwnB1rPUdRLacVE8wtn5X1thp45WlwI6sNwJ5SuPmWMjIFZI5TjnMl5C00F35n1sP9eLmDizvnLIuCAtAy8P7YQkD45d3LY5O/Ucsd4snu3t5U+qogLCu5tOI9fbCqthkNLvUzOSw4kePGKsSZZRwK85AKj2vf7WH9V4w3BwnR4N+FhPPaAV6yAvbRdU+uHqrZiQUwkGqcnQFDAUpYgvDEe+afBgGGRzFlu1sT6ZoIMNEHug1MX1amfq9oR4TE07Y9iw5cxLqNYuIlt3CTfXjDWyKIb7zzIb2mLiOvSyPka61GVkoCiDHAveia3aQBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nF1FiF4dajiEuxKqprrhcbrVFxgJRcd0gCbp+jytIPU=;
 b=pT7NqaK3h7V6tGlOi9KAOIFZVIyMyVWKkkssQ11oiiNirzf+pB46HcfNi4PTmdUqiRPnKFGCJ8lx81lopCQCYoNvuYMBWVpS7jiqNIrfk05LHk+irFC3tV4UZn7XGhgCcVjIyd6k3DctaQ50G0dw2lJ4NsuxcPcow9zpVonJaFgFRBkTghWszjVMjS0yj/gcCXs1kGxCsZNMYCIcBlovvYK17z5Ln7ypoFdt33OG53a3itpj6RilphxHokXrWKaxaIc8pEcX8h1/NSp8EgoEu6M844N4eJOO2j2aQMFJzesy+wLAfOt81Sl1feSGb9cVm9POl9ugJbDtIFlgDBRRwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=lists.infradead.org
 smtp.mailfrom=nvidia.com; dmarc=pass (p=reject sp=reject pct=100) action=none
 header.from=nvidia.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nF1FiF4dajiEuxKqprrhcbrVFxgJRcd0gCbp+jytIPU=;
 b=VBZJJ/g3HJWp5f6vhnNy0/p0s4Ofh6OcAeT2c4beq2lCLvybnHpBkRlIm36Beu+Ct5VHOXN4pq3yaQPd85C4aiMmkT+TQGvMa+e86bs5JJr/KDKiUNY4mS+WiehHfkbNKJszmN1txiL8KQf2q1h5JnUM1R/vNnVajpHKw+PhB9fgya4pGdC0GzM2VW6wc+OU5Q/QJp4InqLeq0aHpjUmczUaL0JQRn5KJmjDBFwIGOoGtS51diZPtENYwycYbBX8/olnVaYYY5/PWURcRt91NBohOv1/Jtd9FmfldRBbFKSwClr50QZ32uDiXTH4/AG9tBbxeLQ3w+RieiM8MelV8g==
Received: from CH2PR20CA0004.namprd20.prod.outlook.com (2603:10b6:610:58::14)
 by SN7PR12MB7853.namprd12.prod.outlook.com (2603:10b6:806:348::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.5; Wed, 2 Dec 2026
 14:53:08 +0000
Received: from BL6PEPF0006C3E0.namprd02.prod.outlook.com
 (2603:10b6:610:58:cafe::75) by CH2PR20CA0004.outlook.office365.com
 (2603:10b6:610:58::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 14:53:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BL6PEPF0006C3E0.mail.protection.outlook.com (10.167.249.235) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 14:53:07 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 06:52:39 -0800
Received: from [127.0.1.1] (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 06:52:37 -0800
From: Jon Hunter <jonathanh@nvidia.com>
Subject: [PATCH v2 0/2] Update USB PHY fuse calibration for Tegra264
Date: Wed, 2 Dec 2026 14:52:16 +0000
Message-ID: <20261202-tegra-phy-tegra264-v2-0-2ef15ed73f2c@nvidia.com>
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
X-B4-Tracking: v=1; b=H4sIAKAwEGsC/32NzQqDMBCEX0X23BQ3VQk99T2Kh/ysuoWqJDZUx
 Hdvovfe5oOZ+TYI5JkC3IsNPEUOPI0J5KUAO+ixJ8EuMchSNojYiIV6r8U8rGeSTSWkIWeUQ6p
 UB2k4e+r4e5w+25PDx7zILvkpNwYOy+TXwxox9/4KIopSaCWNIix1Xd8eY2TH+mqnN7T7vv8AC
 Vmds8cAAAA=
X-Change-ID: 20261116-tegra-phy-tegra264-2bedb8d1e48f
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
X-MS-TrafficTypeDiagnostic: BL6PEPF0006C3E0:EE_|SN7PR12MB7853:EE_
X-MS-Office365-Filtering-Correlation-Id: 334cddec-fdaa-4edf-0f56-08df5083f9f3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|82310400026|376014|23010399003|36860700016|18002099003|261009223027099003|13003099007|10067099003|11063799006|261102123227099003|261021121427099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	YWGVUun1J4tsTgqMO+f4nRjmZ9bKDppYliv5ARqyVpkYn4boA6rvDXcVTN0AOf2J2HyFl7OIRaeScRuc5Dq6mTR9pc4kF21GMXl07Rm4kmOP6wWdswZjzqtMt1VSc2KUCRgUHK/3My+LA04PQanePRsqF5jMpVs73Ig7MTHNu13n0Sd2xSNCaM+TtxL46PNKJdnICzSdcigAUDVeWmmmgCnDki/jpVOnzyn8vURnTwqW+HGjKhUP7wcvMh7P1NkEuIGeJ6divhYjU2l0rwRmrwECpykZfIgXBTkNTfC62CO2krvJicGFo5uFmyhxiZisSuOYNmiljWh9egKWTX4hPIVFSXmEH79EKrV3SnU2hA/q4WcXbwZBvUQxeN/BBB90LQrYTisoY1U6C7mnaU+dLG6DOx/0R5AQ8NE2FP+coxBzxpX3uTDfOYoCDEyVsi+PSmXJMSzu3/V/XnjreOwTHCSjfuIbKwoa8vvQAl7OJiHnYbsz9jRf2G12aRaO8H2gJCSRJrL7JUJbFr6DIsa6vKFPVzOP9aps8vwxpOsDJWVbGM0CsBNacA/923sOWUG3lkQkuze8iW9whH1F3B9t3/EUdwWMlig0cFJXJyA7RIluAUaz1j6ffFwiql2DYutnWUlb6LfW9Y374EwUbh/aEFPMXh64izqHxoS+sEZRUHFNhQ/EyPQXaae8Ftj48bLRLGoDA/cdouPpJiStxM5eYA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(82310400026)(376014)(23010399003)(36860700016)(18002099003)(261009223027099003)(13003099007)(10067099003)(11063799006)(261102123227099003)(261021121427099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	HxSku59BBBlb7mt6BoilENJQtAutlv6XDRq/l4G0Bprb60qhutdEEPQnquIOUR4gsu8prMFTRdUjiVGFd58HisO16iK2ZBbsegQB4cNkeAZLqLz94sCK02hRTK1Zv6Vdujm5qArEXp5zFLYBlc1atcQjElccmDKskxGdq0lLc7AkktcIaKsX2QDWxgDw+Pv12gEb7u2JAQPeoGTsuEKSbSVwxxmkIP1vbOvGVQ+i+ZCHfG5epBvS4mQMLlOvVpc+iSONLu1YbvHvK2sNppkE+p9PEUcVLr/dMtBcLQbhCX6udjcRlgrXWFE5fDafxHolYz2TJ9WkO4AiKBnGPOQ9aFzY96vOXy1UW5tLToYaiiojEV291gwSAAMvfnz8Z1Um1eIfUGJbWr4ido0El8yIUTtWJxTfis4GroYdGOq4s2LJvt4VZk9IOLTNtqW/qRuz
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 14:53:07.1609
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 334cddec-fdaa-4edf-0f56-08df5083f9f3
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL6PEPF0006C3E0.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7853

This series adds additional fuse calibration for the USB PHY on
Tegra264. The first patch simply adds the definitions for the
additional fuse registers and the second patch updates the Tegra USB PHY
driver to use these registers. Given that the first patch is trivial and
there are multiple subsystems touched by this series, it is probably
simpler to merge both via the PHY subsystem with Thierry's ACK.

Signed-off-by: Jon Hunter <jonathanh@nvidia.com>
---
Changes in v2:
- Used 'has_rec_sq_offsets' instead of checking both
  'priv->calib.rec_os && priv->calib.sq_os' as per feedback from Mani.
- Updated change to use FIELD_ macros for handling register fields as
  per feedback from Mani.
- Link to v1: https://patch.msgid.link/20261116-tegra-phy-tegra264-v1-0-a82b8e10a553@nvidia.com

---
Wayne Chang (2):
      soc/tegra: fuse: Add USB fuse calibration registers for Tegra264
      phy: tegra: xusb-tegra186: Extend Tegra264 fuse calibration

 drivers/phy/tegra/xusb-tegra186.c | 57 +++++++++++++++++++++++++++++++++++++++
 drivers/phy/tegra/xusb.h          |  1 +
 include/soc/tegra/fuse.h          |  2 ++
 3 files changed, 60 insertions(+)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20261116-tegra-phy-tegra264-2bedb8d1e48f

Best regards,
--  
Jon Hunter <jonathanh@nvidia.com>

