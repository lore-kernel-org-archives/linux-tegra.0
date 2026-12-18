Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797588695;
	b=USXyYw8k5EoTyg9D36cCLLBifv/AwCMZ8xmUK+3ZIOoDJaqzAeT0j2F4533TmNRbIrW1
	 l47JOvdwI7oIwLBLZkY821ZOIUmjqoRzc3/wKliwUYrcFGjirAOEgR+uhZhy/CO6+FE1Q
	 ISIPlj+VgpJ3x9EtonOD1fY8yMHKl9MScw8SWHo2n12yssfKVkDuZUqnOywb1QxebfinD
	 NIk9whrbaGNKc9OddODjkIswmWcYRDgCkFBpbng6rROtDLb1HZlHA2wpTd5NWB3tCOk68
	 HMAZernJIH/mrn0bn3QnmtV37JMn1MnXgdk8A90cHwfWZhbPrtD5CMWYHZC5IjffgUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588695;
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
	bh=n9kt1ey0fyyKDRMETTmba8Ym6F1P1L8gNA5xXZqGfvc=;
	b=DD1unakQwY5mMuirLsPyT4RsNK8F7GzYreOJ54SkXmMK9rx0ujhOJkZY8hqZwmD/Mn6i
	 MU7p9Kliw0zjTRLd91OjJGPSIYFdgGCb1lqpngWvsi+AWMbGBqzRawBZt/6IPWIYBeZj7
	 Ezxj5NJ6dj0jTiXB9x+bPiX+L07fVDOjgXwLoyK24bxhOsVA7ylswTZ2V4anvi+ytk36h
	 8ampAwDkwDWfJqgXzPMDPzkK2eSfv7fFnaeMpU4XwzwetygcIWOlVFPY9AcsWvYVVxIiy
	 s3u9PV5oARXIUgWH3n6i86gsGnkSO3GCqPmHMgyKvOzTTDZbEAkkM1Zoumiv9fq/LXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=CdSuTGLv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.3
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012003.outbound.protection.outlook.com [40.107.200.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 662F9606A334;
	Fri, 18 Dec 2026 10:11:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 662F9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=CdSuTGLv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wUYasVXakxuMsFRwZk/CH9wjgxz9Iz86vKDdswM5lnkj+ykJoptUIWEL1JUrx2+vaxBwB/r2gnY4D+TB6agojJf1MnR8X0MrqBoVf5pCokK0SE6BaE1H9KrlW+sI13QAEjdzCSTPn2jPXAf7HXgIUIjuxq3o6xdXvbd6FmimYggsAZL9SypH+C2kn+r2lF8A6ZouBWmsp10dZaPg4pUErLq5NShVii2K318Cl++1SV552Xc5RjU4oBLF26ohrfYejWRcZeB/SRmXB0FGiXvUpi3COH7KtJvh4keB0DVh1BINFVTxyVrnMfYJh6TFRFiBJroiXVQimh8AgyCFrQUelg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n9kt1ey0fyyKDRMETTmba8Ym6F1P1L8gNA5xXZqGfvc=;
 b=l8noHecfGIuR7j8sAVFRSIttfRp775X0mIKFsLD7ekknN5w1Vxxq/VxELlm/HrqdR0syB16cPrhaFDGrH6XVc3pulwjgyumYPWvw9OV2tJ5hpvOC1kLFFTqXFRoZKzqzwG0VEk2cqTb0tNNfco9rRlV0DILyAeYqbz9nOfdfhweM4Sq3JC8MRiIOmIElAaVKr5i0btk7kSGr/4YAD9t0zZpGSZRIxk14Iq9HTkElxafuNoiHYI21dzoqhMBMfspY1Mn8rb6IoTUzIsOkci11e22o7RIczI9R7SNqFyc0oMnYecqHDHd/3KbMME/Qv3A53UoVD9863w0MXtcPpxmKsg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n9kt1ey0fyyKDRMETTmba8Ym6F1P1L8gNA5xXZqGfvc=;
 b=CdSuTGLv4AIC4XPlxw679u3wdcq5/CAchQucJBca9mE/feoab/zHMvH1uiPeU6xTmcgpNtRngzyojT6haDZZ8kcXcxIR9rABcW5VZY7CY7pp99AbfnU/xp50IyyTO6LGmivfSggTgbGnN0jkJBgrMXowXkGBpxuOclueSTfz+W3ZecSsH6wzLJWttMhnQDpgYcvW7LR8JmdiQBG7i40X8/9mauNaKvNgxfYvgtfR+TLEHlbW6kf9XM9rUxaisLkeFTcfT5Ro/IP/DWErRcaIsyJQL+P5L+VOdHoYIqeee8cZ9JItaf30CQhrs2hTWPvoSO2KOxBFP+KPGUWMOaKeDA==
Received: from BN9P223CA0002.NAMP223.PROD.OUTLOOK.COM (2603:10b6:408:10b::7)
 by DS7PR12MB5768.namprd12.prod.outlook.com (2603:10b6:8:77::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 10:11:28 +0000
Received: from BN3PEPF00022BC2.namprd05.prod.outlook.com
 (2603:10b6:408:10b:cafe::44) by BN9P223CA0002.outlook.office365.com
 (2603:10b6:408:10b::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 10:11:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BN3PEPF00022BC2.mail.protection.outlook.com (10.167.248.213) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 10:11:27 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 18 Dec
 2026 02:11:10 -0800
Received: from [127.0.1.1] (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 18 Dec
 2026 02:11:08 -0800
From: Jon Hunter <jonathanh@nvidia.com>
Subject: [PATCH v2 0/3] usb: gadget: tegra-xudc: Fixes from sashiko review
Date: Fri, 18 Dec 2026 10:10:57 +0000
Message-ID: <20261218-tegra-usb-v2-0-2621f0151d5d@nvidia.com>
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
X-B4-Tracking: v=1; b=H4sIALEGJWsC/03MywrCMBCF4VcpszaSC03UVd9DuhibaTsLU0lqU
 Ere3VgQXP6Hw7dBosiU4NJsEClz4iXU0IcGhhnDRIJ9bdBSW6VVK1aaIopnugklRzTSaiJ3gvp
 /RBr5tVvXvvbMaV3ie6ez+q4/xf0pWQkp0KJpHRnj/bkLmT3jcVju0JdSPnNg7hOjAAAA
X-Change-ID: 20261215-tegra-usb-10fa3062ee78
To: Neill Kapron <nkapron@google.com>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>, Thierry Reding <thierry.reding@kernel.org>,
	Felipe Balbi <felipe.balbi@linux.intel.com>, Nagarjuna Kristam
	<nkristam@nvidia.com>
CC: Thierry Reding <treding@nvidia.com>, <linux-usb@vger.kernel.org>,
	<linux-tegra@vger.kernel.org>, Jon Hunter <jonathanh@nvidia.com>
X-Mailer: b4 0.16.1-dev
X-ClientProxiedBy: rnnvmail201.nvidia.com (10.129.68.8) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BC2:EE_|DS7PR12MB5768:EE_
X-MS-Office365-Filtering-Correlation-Id: 03fbcde8-adfa-48bc-cb6d-08df5cef47b7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|23010399003|376014|1800799024|11063799006|56012099006|13003099007|18002099003|261028144727099003|261022105027099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Y2oisjXJzDcM/gomLZJd+zXUUrjUCuZrdKM0nxiiyB/1F6Srn/w2eIXLS4KO6JueasJygvHAAkJVgFZ7i6wLuHV81FzyO13G/I92FXQLSdo1VsaD24y152gyvdk9KTJcAa0Tuc30wfEhZmruxDuBSkq4BhbcCg0KR0mfMAihxM7jTDBtWlIrj1fz3pbhuQfPld6gRo1J3gMXLrWZ/VMGfDAYO1qwZQ965zL0H2oLS2YJWkjBg8JqXXdwBGSTbPlJJJh2RH2vsMth5iZIOBKMSaHFXHcP/wyY+LTxdA6KJY/wpmKmTmCjWwJ6Mf71KVEn7IYQlnxu0cAN04QbqH0apRYFOE7omMq/VgXM2o15MwD8BNcgDSp7HO+H32YZT9bN7ODq+ETljRAsteYvNpDbHLZJP07q4ixjK4jhCYljzuAs20zXlmTr0+iwBZ1U7xnWT0hri7GzhUZE77U8tyc5M/JmL6JXS4lXqJJLDddeHPjHs77jgXAaixLWKZ71yWPWzh0e9EYVkQnWSArb+DSC2CDEBcg6eD+dx5jmJirf6LbUoYECTcecpNu+9X5KnxTj972T7huQ6fM8+HMHyizwNxZqq8WjLLxKYx+YHoxLYl9Hl4FcB4ekXalFJWAnKNQ1prpf5DvLkdNJwA3XmyJQu7zq6JC2XsbJwtj74PNejNcezVf3I8h9YGI+Lk87AooEhFJUb7IK5yyvbITRTDLQGg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(23010399003)(376014)(1800799024)(11063799006)(56012099006)(13003099007)(18002099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	mVTEudN0C9DJZPj8jfYfX0RPYBldSqPiba/5rXEdZGC0TrxVz5kHowXign5UfjedRDXpbs9aFG/26HaD5OL4vi22pGVEptjg2Fr0yoFDujMZU6xXha7EKwLI3bVmmZOsimkai3/Is9cVT6PJIgv1a1XSzCpePNxTBJyY0GJO6j1JKoqDE98ttp1h48qK8E5Pl8u167bfeBzTXXVAgL/o0ny8iBIviC0weIH07EU9hlIiXUn4jvLI6alwP9u2YsdrWWHZ9L0It20Yu3AjnGOdQEQnMCVo/vdVchtL6s0cpIoDT8tTUFi3VUXPvWkrQgN0Gp+m4ZCYnktPZP3I+r92I6XKeCP/W+PCv+g56jwYG6YdPsqd3jD6M/jHsJ2ZeTFOm7IdcyAhUm8dBIYjdxgkh6OawfUq1zGPo/iymRO9ARAm/JggH/o7nyzkyk+uwilv
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 10:11:27.8175
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 03fbcde8-adfa-48bc-cb6d-08df5cef47b7
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BC2.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5768

While adding support for Tegra238 and Tegra264 to the Tegra XUDC
driver, sashiko reported some pre-existing issues with the Tegra XUDC
driver [0]. These follow-up fixes address these issues.

[0] https://sashiko.dev/#/patchset/20261208-tegra-usb-v3-0-64bea49895d1@nvidia.com

Signed-off-by: Jon Hunter <jonathanh@nvidia.com>
---
Changes in v2:
- Addressed further feedback from sashiko for patch 2/3 about
  calling disable_irq() before acquiring the lock in
  tegra_xudc_deactivate().
- Link to v1: https://patch.msgid.link/20261217-tegra-usb-v1-0-a6a357e33dd9@nvidia.com

---
Jon Hunter (3):
      usb: gadget: tegra-xudc: Check current device-mode on suspend
      usb: gadget: tegra-xudc: Quiesce IRQ before powergating
      usb: gadget: tegra-xudc: Deactivate on probe failure

 drivers/usb/gadget/udc/tegra-xudc.c | 34 +++++++++++++++++++++++++---------
 1 file changed, 25 insertions(+), 9 deletions(-)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261215-tegra-usb-10fa3062ee78

Best regards,
--  
Jon Hunter <jonathanh@nvidia.com>

