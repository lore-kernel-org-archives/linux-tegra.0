Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796737999;
	b=k5hw5rF2O7CwuTnj4MSJK0adbdaaeT8wc9sS51iKIsGOmzwsvI0cs83ztHaAyn7wFXnb
	 c/e22BjpsyDQ1cwCxMcvcrJeCPEyNcrTUudVWdW+6hWKg60GgtWYkSox51palHitB+IwN
	 +rG1WoFQo9FsMVtva1xiYWrf4EUiboCpjzE8WhgwWHYwyelm8GIsYuZRAVPNFH4lTz+K6
	 B46ENS5mT7W7h5x09ltz9gyR0ckNrNWntssthfAlPeeWXDM7ZGRUyzcwLjo7+XrCaLI10
	 ls2JFt6n58NqRddyca6fPvPWdCX0cA8j3CJWSLyfN/5ppmT6jeGFZHbZCPkx6iywMsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737999;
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
	bh=L78MTEMzZz7by0uas7NbX1g9U8eGPvmLdGGvRnpVxPs=;
	b=sDrAC25qr5V3srRmsHhTpyC4HkPtQA9g1bbxBfh/WpCjm1VRimY8Ut4F2H3TSnxo3DQh
	 DGel+4PEq8qlZ8rF8UiA+4CaOfIrnxSGFOg5h0jELYIkc/LouzPTXfwt+NpkDD+BZNlbB
	 A+rzS4ZKWqaARNH3i5rIhldk8crvOXmqSXehJG58Xdd1KgrGSQrIPntwlp56HVYJQue/w
	 EcCX0VKbuGAxEDG73Bm35xR+5fqOSUMOE0D4spsTkl9hxKvmHWESmOPneQ22ofnoSPCZZ
	 LJcGJ49xuRTwFrjhnDFWSdYp2V7VrbZhJL3ZqyVu8KLxJhKR1umZo9o1qmIbwc6+Usg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZSR6oNCQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.52
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012052.outbound.protection.outlook.com [40.107.209.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89791606A31D;
	Tue,  8 Dec 2026 13:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89791606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZSR6oNCQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T731n9h9PlOpRTk2PsOTouWHIrTau+HPaIeqwW82VsmQYdFjWs5Wtmmgfe5DHMGaClnoi7NeL/4Z3uWOP5q2fpU2PRlwFhqiA71LPRAAh+D4RDwcWq19m571j4Zcz8IorJmArrMbEAF/QHBwDByVEgUFFcViEYXmTD2hXPhsizDSDlsbGSh5z9j/LoV9y9yUy2wc4v/HQaiGbFTXGxvV2XWO3fRCFyOJxZRxi2coCmd8Jap15uiRuKgNDQeEzCq0hBY73Bez1Dh/c89ZbKweA0pzdXtUxX3ephxjcqjSosAdkpFnVRleNFRfr8CyI2lOvcuYmU5JdLEVQpxs1S/D8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=L78MTEMzZz7by0uas7NbX1g9U8eGPvmLdGGvRnpVxPs=;
 b=O7HK9zjIoli38DmlZ/u1Z7FjCbxiAhNBmjWu/3KnEBtzNd+nE0lWynd7jgwuPMedVftjv6rpS+1iUgohIq17gJBY3upgBNUCwm0Tg+a9tlybRX/9ut2+Oww0bhkmdZRyS4RuS5wvHlT0Bv5z8A90EC2rjF6Nl9bSQm1IhaxwTouEKIOIBdlE0D5AlC6XQw1FuwN9yjWaHYu6P03R9ApaMP1b2D1GXUgG2kAm8brw61o2Eayx+AMZUoQEEtSgMGbipHfPXgXylJx6r1eUXOEmDa4vP5XluC5qCC35cXvdVCadiGLlB6F3Etm2sfc5M4miGA20kSEfdUCyVNRvUHLujQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=L78MTEMzZz7by0uas7NbX1g9U8eGPvmLdGGvRnpVxPs=;
 b=ZSR6oNCQykp7+oPyQEOJsLtcSO+EjriNtwCxqGdPW/FkQcKoMPNgYKxJ7k0iTID2a2YjohMklU36sUqTCdbR3QzhR8PAovlm/PSEkyKU6Keugzu92mx4+8elJfBqt8uaczM8IfpaB+B3SAj8JkDvIK4zcz59TMOoC1BZuUqbPx9RRXhwoyB9oEAry9aaS8jhQqzNYL+VWHR9iZSX5a4zAxmI+GIGdQSAHesbm4goIep95YgNCarwz5h1Ae50kUcQCvh2t3mAKCKNBjlv/vteA+BNP62D2YufWplNzgC9G+l8u5rRvjrxcPRUooB3tDFSa+VTt1A9qSn4Bt++hfpd/w==
Received: from SJ0PR03CA0200.namprd03.prod.outlook.com (2603:10b6:a03:2ef::25)
 by IA0PR12MB8301.namprd12.prod.outlook.com (2603:10b6:208:40b::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 13:53:14 +0000
Received: from SJ1PEPF00002321.namprd03.prod.outlook.com
 (2603:10b6:a03:2ef:cafe::a0) by SJ0PR03CA0200.outlook.office365.com
 (2603:10b6:a03:2ef::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.522.19 via Frontend Transport; Tue, 8
 Dec 2026 13:53:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ1PEPF00002321.mail.protection.outlook.com (10.167.242.91) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 13:53:14 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 05:52:58 -0800
Received: from [127.0.1.1] (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 05:52:54 -0800
From: Jon Hunter <jonathanh@nvidia.com>
Subject: [PATCH v3 00/11] usb: Add support for Tegra238 and device support
 for Tegra264
Date: Tue, 8 Dec 2026 13:52:35 +0000
Message-ID: <20261208-tegra-usb-v3-0-64bea49895d1@nvidia.com>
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
X-B4-Tracking: v=1; b=H4sIAKMLGGsC/2XNwW7CMAwG4FdBOS/ITtIm5cR7TBxCYiCHtVtSo
 iHUd59haGTiYum3/P2+ikI5URGb1VVkqqmkaeSg31YinPx4JJkiZ6FA9TCgkzMds5fnspedixg
 dkLGDFXz/memQvu9d77vfnOnrzJXzc3lKZZ7y5f6v4m37qFbYVFeUIK3xg+q87qJT27GmmPw6T
 B/iVlPVH0XEvqWKqVF0CKD9YAFeqH5SHi3VTKN1ngBtH/bhhZqW6pYapmANOWbU6/90WZYfCHV
 5rGkBAAA=
X-Change-ID: 20260918-tegra-usb-58d1d80e4797
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, Thierry Reding <thierry.reding@kernel.org>, "Nagarjuna
 Kristam" <nkristam@nvidia.com>, JC Kuo <jckuo@nvidia.com>, Mathias Nyman
	<mathias.nyman@intel.com>
CC: Thierry Reding <thierry.reding@gmail.com>, <linux-usb@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <linux-tegra@vger.kernel.org>, Thierry Reding
	<treding@nvidia.com>, Wayne Chang <waynec@nvidia.com>, Jon Hunter
	<jonathanh@nvidia.com>, Krzysztof Kozlowski
	<krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002321:EE_|IA0PR12MB8301:EE_
X-MS-Office365-Filtering-Correlation-Id: 74130ade-8279-42d9-ad50-08df55329af5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|7416014|36860700016|1800799024|376014|11063799006|6133799003|18002099003|13003099007|10067099003|56012099006|261026140227099003|261022105027099003|261102123227099003|261022113327099003|261021121427099003|261021123027099003|261022075727099003|261009223027099003|261026121527099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	eFNjHcpdc4kcBOcw7rnOx6Y3m2GbMV8iEpAjB+5W1xa4+0xUAq+obIlYV7cC+dsXpspk3R/1JWcphi5BsXBKrUJNQ0q52LPHSRBjhvt7a1WuDvUS0/kXeKOzrhleVZIZeQP2ehp32lPrj6m2tjXknxWmoJWauLSrlF9HpcB6K1r3gnqzm48c2TNeCyNi2XXfT50ABoY6TO4Ed5FkdnpukyGU3YJYnccYjanM569Vs5YN1apOnspJvcGMnNlnGbkfG4icRz2drtu3PEUCmMTfWNwGwWd7+bdwyaHHc2MiFjC8QjzuFF8mKf5Gbszh6gFv4ZZGA26RXi0YT64uaGd6sngHQDKrfo/0z5V1JiBcaIu3SOe3/8pPwM97rOGC/ufFL5JjShMJ8vZphX9lRNdiQGDcCHuGLiWnYWyaEfeaCBUbiWqV/4GFlkLFXHZpvylSJAkQz+BPrMTfnlDR5f/1fwJoE9IJr/G/Q77xd9bYE7H74nlZ0uQoYMpRc8iY+IReDRHoBG/SMbBlvn+leScDEZaleMFBN6oaWPl+17qSZFNICSRGxwqli+/2Vd78pYj38ob8A+pl0ky+QCpST5tygF7AhP2Q1xHBjUb7sRH+qL0zlgHhbL7fzincCg0nEmfjycFdtOrb9LAp6YqAWlIhzzXWZBHfbr6Od2hbtW4CHbN1u/If0tRpoTjii38l6obQcORDIwmIGsgOT/LoPoZqFQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(7416014)(36860700016)(1800799024)(376014)(11063799006)(6133799003)(18002099003)(13003099007)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261102123227099003)(261022113327099003)(261021121427099003)(261021123027099003)(261022075727099003)(261009223027099003)(261026121527099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	/ktxTHR4R4HxNxXIw4djOb9Dm83Fy/hbLp8Lg67aA4iui3pjNaQStjRk+DJrquDn5PMqmkvrQGe4OtY6fEuQjkJV1KU/DOTJMMpu+p0K6HsGwhr6dK1HK/9kmpz+Q0ib/72yhRzNgzv0KTYIjPeFwn61r/pKyShyZ5GB6+v6/I0Z45MipMKmmdG0QaRLFLy2tQFMkxF+WBhWfHfrF5OfIV/hXF8v8xFZzVMnUtZmYCCDmPP5qOceKH1By85A9UXCzLNhI1arXtJGGuZV0amlj0GZQ1TsThEIvuX6JtaolxwBX5/2Rp/arMG4nVGSke5QEdxfFOc4Y5wQJ54qJ1+baWxDyco0VDDYAY/kuIDR2uuLumgtwF5AAz/7LlZGMmrAM/CVXVXNxXAB7h3qjNKdanPGUGAuhhftFBPuyor+H8ROeRV/PSGkfEwukV9sfSwx
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:53:14.6042
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 74130ade-8279-42d9-ad50-08df55329af5
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF00002321.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8301

Add USB device and host support for the Tegra238 device and add
USB device support for the Tegra264 device. USB host support for
Tegra264 is already present in the base tree.

The series adds the necessary device-tree binding updates for these
devices and adds the SoC data to the USB drivers. For the Tegra264 USB
device, the register offsets and default settings differ from previous
generations and so the driver has been updated accordingly.

The series also fixes CNT65 register programming and preserves runtime
PM state across system suspend in the Tegra XUDC driver, and replaces an
unintended comma with a semicolon in the Tegra XHCI driver.

Signed-off-by: Jon Hunter <jonathanh@nvidia.com>
---
Changes in v3:
- Added Krzysztof's reviewed-by for 'Add required properties' patch.
- Dropped 'xusb' prefix for reset-names in Tegra XHCI and XUDC bindings
  and updated the corresponding drivers accordingly.
- Added Rob's reviewed-by for 'Add Tegra238 XUDC support' patch after
  updating the reset names.
- The patch "usb: xhci: tegra: Fix missing semi-colon" has already been
  queued up.
- Added 'ss_reset_deasserted' variable to both XHCI and XUDC drivers to
  ensure shared superspeed reset is asserted when needed on driver
  removal.
- Link to v2: https://patch.msgid.link/20261116-tegra-usb-v2-0-42efc03a9700@nvidia.com

Changes in v2:
- Added a patch documenting required properties for the Tegra234 XUSB
  binding.
- Updated Tegra238 XHCI and XUDC bindings to require resets instead of
  power domains.
- Limited Tegra238 XHCI bindings to eight interrupts and one IOMMU entry,
  and clarified the PHY counts in the binding commit messages.
- Updated Tegra238 XHCI and XUDC drivers to manage resets directly.
- Added a patch replacing an unintended comma with a semicolon in the
  XHCI driver.
- Extended the CNT65 fix to cover both limiting and restoring port speed.
- Added a patch preserving XUDC runtime PM state across system suspend.
- Link to v1: https://patch.msgid.link/20260921-tegra-usb-v1-0-74a925a35d82@nvidia.com

---
Jon Hunter (11):
      dt-bindings: usb: tegra234-xusb: Add required properties
      dt-bindings: usb: Add Tegra238 XUSB host controller support
      dt-bindings: usb: tegra-xudc: Add Tegra238 XUDC support
      dt-bindings: usb: tegra-xudc: Add Tegra264 XUDC support
      usb: xhci: tegra: Add support for Tegra238
      usb: gadget: tegra-xudc: Fix CNT65 configuration
      usb: gadget: tegra-xudc: Preserve runtime PM across system suspend
      usb: gadget: tegra-xudc: Add support for Tegra238
      usb: gadget: tegra-xudc: Add SSPX register offset to SoC data
      usb: gadget: tegra-xudc: Add default settings to SoC data
      usb: gadget: tegra-xudc: Add support for Tegra264

 .../devicetree/bindings/usb/nvidia,tegra-xudc.yaml |  38 ++-
 .../bindings/usb/nvidia,tegra234-xusb.yaml         |  57 ++++
 drivers/usb/gadget/udc/tegra-xudc.c                | 348 ++++++++++++++++-----
 drivers/usb/host/xhci-tegra.c                      | 140 +++++++--
 4 files changed, 479 insertions(+), 104 deletions(-)
---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20260918-tegra-usb-58d1d80e4797

Best regards,
-- 
Jon Hunter <jonathanh@nvidia.com>

