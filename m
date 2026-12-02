Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796233456;
	b=zknjME5vwLqbRgYr45t8QYmoydQQ+8hNPmw7eMn84zI8Zf87f7u8okTSC/MYTPhE2tZQ
	 FAXiM3a3SrwA3LAd6LKAPUkTAdizURBvm8UTLey4abdPn9CE5FCwwBkANMkhUA6JOWVOS
	 6ll+izO15kq7aPbANAAsO5/wKz4ShbcL4eN6HgoODeuvJumaxJROF2CdunX1udVDYQhsb
	 jEDwa8mDmCAOSOOzl6yjZU0af9kV/0uoBM+3K+JYfLYf8PRItmBBp7aeqYVSZpfZRz6Yd
	 E6PSNpNmFX3xWpmrPMR9sk5tuxr87f1q1mZL+9RYtH3A3WXK0WOuHaULwR1B53tKafw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233456;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Reason;
	bh=b6T6f6FZzQsBCtNEa8hptq3pLWJc8RFH/zl61IAfvgE=;
	b=J95Sn5++vJ+EfLlcUZuvABlwmJowLfI0c0FH7owMVeFcde+0e+L/m7psLx+G6yRynFvN
	 2a2cj81m3q3xoLGqLQ6XFxpQluMynLBorOlw+Y0M+HCxRg/7RtZ0zE5THUSj2YoCb5nT3
	 8yrZ/V+1YCBpjIjPrALNHOjLfiJa0eauDHG2m6CGRqPWhzsL/cAmy0T8QQTTc7EIF1cV5
	 GOUvaya6CoyVduIQuDhgcKktzyRp7+cnJg7Ks0bPsbxTsGxdKkPylEZBXKmz4ryikp1hO
	 sgEGNsm8FzCY8QwV4YCei+qqaVtCv3fSgZl1jIQ7HhJSBmcuh2zvLucEi9bvqsctoVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=Lo9YYnHH;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=QQL302Zz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D13BF606A322;
	Wed,  2 Dec 2026 17:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D13BF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=Lo9YYnHH;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=QQL302Zz
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2FqNsc1658583;
	Wed, 2 Dec 2026 11:43:33 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=b6T6f6FZzQsBCtNEa8
	hptq3pLWJc8RFH/zl61IAfvgE=; b=Lo9YYnHH7ZVNP37CJJqSwocc5WIj2Q2ep2
	qSvY1DCcqTuUjJeZAcEKrcYwkDLul1qO36ut4leEJHUWevMoC0LtwhwhEfiEXNtc
	bmR62c48yC/w7J5hPCQxNA1f9/p0G+sbyJWPQ4ShXiJQLPkto55/obQ6oZNHB2h0
	JsqUgol56Xuz2GMDRadw6DeB158tXNAXlD6xl18XMEpYHZfE3vfskmcfeiwCx3sC
	KbcFODxtT/xiolVPYlbrIsnXrR5Oa/QbCKZPmdMshXPHKt64aVSdmUu9e+fBwkdf
	77sZbC5uI4YvuS0AV6RUDbfxAeMJUuaTIKPALGliRzuyrH19St3Q==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11020087.outbound.protection.outlook.com [52.101.201.87])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4ja81vh922-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 11:43:32 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l5h6K7rANVYujdkUD+uZUs3NohoPIDiDcBYaJAwqpRqmV7vbptq7tEfwP7EKDyOQ+dq0fQQl6O+ac/nJb6yZj5vwSKWiQ46DZrESVrn9aPeceFZTBmj0iMrMpHfvN5DcisnRCQXuytAkaO8zeV1jR+ZzLANjH9MpySaeFQvGbuTglgxZwCGWiEg1R03qIWPGemwUAeQVBGbytRCZbTsTnXSWT5cqGJ6s6gok9kes0xWHBjZtVhbA8jesCXZ+T1A4ewBoZrjVsy/0fw8BYtf5pMrSOZzqMCdBKy2KaFkvQN24daAPh1C9an+J2IDZKaXSjrACk0EPcrZeiC1bzdiT5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=b6T6f6FZzQsBCtNEa8hptq3pLWJc8RFH/zl61IAfvgE=;
 b=DjAtphYRuykSFoF+Kgzys0kxsDSZWh/Qon1XSvXp4uiwlakVx5vC7GuHiwFqfMErV35ui1VYUoBbiuRJECDRa61sR1nTYXks9g6aegIqAis0PRwxufGTiBw/YaT0pjT1THXApJM9sIU0fKt21CnlbbNirFQb0lGmjlCAjLR/mLb/IiZ36F7+y92itgudQ1ibU+/2kY8HWeL6bKJ3FmS+KQDE0qVWXnOVvXBEhd0ruCB8VdXK6iFYRP8WS519Cjo9s9xLPsfSo6FH6CNp+0fV0HAcQSvPxdKqNl+CSPlXn3Ztbd4rEsNfGVAy0GXMGYN73c98qbhaIG1FTrglHw5ong==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=b6T6f6FZzQsBCtNEa8hptq3pLWJc8RFH/zl61IAfvgE=;
 b=QQL302ZzZPaxWgzmOuti7KK8CX/avP5CPQRKWIFBRnXGQBS/3n8FKGg/+l4Er7pN9hLkS64Ke88K4ADVHdAqU80EzBYtS09iwJN9S5EHRCU3olvhlOL1UUJhTdMWcpGsZz9CCNpOchkPN3f5LxLS0qorU3Qd31E9JG+1K3x9mIs=
Received: from BY3PR03CA0009.namprd03.prod.outlook.com (2603:10b6:a03:39a::14)
 by PH3PPF733409DC8.namprd19.prod.outlook.com (2603:10b6:518:1::c2d) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 17:42:44 +0000
Received: from EA8PEPF0000000A.namprd05.prod.outlook.com
 (2603:10b6:a03:39a:cafe::2) by BY3PR03CA0009.outlook.office365.com
 (2603:10b6:a03:39a::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.11 via Frontend Transport; Wed, 2
 Dec 2026 17:42:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 EA8PEPF0000000A.mail.protection.outlook.com (10.167.249.233) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Wed, 2 Dec 2026 17:42:43 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id A573D406540;
	Wed,  2 Dec 2026 17:42:41 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 8C2F2822552;
	Wed,  2 Dec 2026 17:42:41 +0000 (UTC)
Date: Wed, 2 Dec 2026 17:42:40 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: arina.kharlamova@mbzuai.ac.ae
Cc: Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>,
        Heiko Stuebner <heiko@sntech.de>,
        Sugar Zhang <sugar.zhang@rock-chips.com>,
        Thierry Reding <thierry.reding@kernel.org>,
        Jonathan Hunter <jonathanh@nvidia.com>,
        Sameer Pujar <spujar@nvidia.com>, Liam Girdwood <lgirdwood@gmail.com>,
        linux-sound@vger.kernel.org, patches@opensource.cirrus.com,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org, linux-tegra@vger.kernel.org,
        Wentao Liang <vulab@iscas.ac.cn>
Subject: Re: [PATCH 2/6] ASoC: wm8903: Use devm_gpiochip_add_data() to add
 the GPIO chip
Message-ID: <axBYkG/jMvMqYeXu@opensource.cirrus.com>
References: <20261201-s2p-asoc-misc-v1-0-eda774714731@mbzuai.ac.ae>
 <20261201-s2p-asoc-misc-v1-2-eda774714731@mbzuai.ac.ae>
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-s2p-asoc-misc-v1-2-eda774714731@mbzuai.ac.ae>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EA8PEPF0000000A:EE_|PH3PPF733409DC8:EE_
X-MS-Office365-Filtering-Correlation-Id: 279fd916-a1b3-4aad-32ef-08df509bab4b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|61400799027|36860700016|376014|7416014|11063799006|4143699003|6133799003|16102099003|261022075727099003|10067099003|56012099006|261026140227099003|261102123227099003|261028144727099003|261022105027099003|261021121427099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	8iLWdhyAcS3aiNnBnrrVo+eeW6b98ih69EUNrAb2At3UyitHP2NVonjarUa7f9PFflJvi1x/i81oa8B26Ghm2onQna+BiFR9y4L8wTTzhovDYvjW71668GxWAEc9GOb1E7YIu60I/mRLo9Z2t8x0Ppv3L/L49MAlg1GtEfhWiQlJZ79OQddlIbJ1nSXSYzbRWzcO4wxVU+z7OqiHq1sC3vwjC1NPw27tZsSZhXq426gM3mMS6wMUM2SiOGoWhS3mr6/4//Hx4MGwRT/auf942kRaQtW/EHzjdYkpPd3RLyJzGq9WJkqxv1cLJchi6SkVv58c4rPXIpi1gyattoYte3c3XKphKUVV+73NbcPStkKN1hHi2LXI4uc6QLuDDld+6pO7vVvVB2EmINWkFVZr2ManoD83CjyIP2w3Ziu83wHi0DeH4SybH1Q1/+TIJxoLuyWLCO19TNKIp1xid0q4JBv4fck2kgYRrTm134S0i86R9eCeLqLl0ar3dGShxZM9k7O4q+FtWIss2ouoODD7U/QdGOAGoE5w8dytLK7JT0bSqDWoq3m9OcCnthfm+zwkQmwhWhj509s4Z6Y8HE6NIsDF+sjQBWjvoGncvXksPTIoxiS/cqc5ppRW6aCsqzYkAwroSfnHQvnmKhJ0WTTs7HQewZT5ijqFJ52RRFPKzy2SdlbB548E74Eg3vfDkkPeNcfRPjIZx6w5nD4EEfolew==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(61400799027)(36860700016)(376014)(7416014)(11063799006)(4143699003)(6133799003)(16102099003)(261022075727099003)(10067099003)(56012099006)(261026140227099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003)(22082099003)(18002099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	4JtShhNAADmxzTMhN3TvFc0WfmTW+D4l+dx2oKkUq4UN2F83pqrflgtsVw8YxddncXfnVMQcHcxbLOW5dynY0CP2LLtJI64ZfnNa2gYvqhtuvzBcki3epFjkFBRyJRg1UGvkMI/fwXmUvLJC2JKos0ozD+Sq5psk2LHn+EXLSqcuSzbWzOemxPNiX0GQYV2cJH8E5X3dsfKRrYNsOf+45RhiLyDJnRgzZnWsck8VSLp0Z1crr+raV4UZ4xIh9/upE5w5VpP7lwx0ynlbfS4u5GPYYDtj7Sy0GVUsv5hXLXu/6U6f/G660Ce7NNNr4DGecUdM7VREi+g7kS8SpttVhbvdqudW5eVpLktCuR8XZqOgcuOnRYxNtldrBabY3dV4f1aHCynC2cjQ8lNZfrwheLNNG3ZaflWRu6SydVDZg6qG3d0DVgkafMYuqv+YfxI3
X-Exchange-RoutingPolicyChecked:
	ac+7UypemaqIj8WNpsSfYthhIaRMEZhb1aPorEuqR8o53Ui+yjzdB5tMa63BXa4Fls5bF+YcIUOo6CFtpk3Kf/NZ0uWB0pjS0WLZMDZ0qoe5Ty4dfuBxjlornStYe5uThxaWcBSLM8xsdUcGXO45LtxD6jNzdu2OxVV7n5LdMNgElpRdxIuh8SXYQJjxb9zyj6uD2R6wYWCs2pFXYI7jB7mr1QdakKS2fpEv3I44gUoWFB+c6WVPh5MwC33ic1uAKYlAIU1+OY9tNgwf3EdsqLZhlZf3mNYy1DxQFoiUxfnE7GH+P+TKwEVx6FDlykxbivcn43Khj03xkZvq6PImkQ==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:42:43.0616
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 279fd916-a1b3-4aad-32ef-08df509bab4b
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-EA8PEPF0000000A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPF733409DC8
X-Proofpoint-GUID: xPh_4Rb_FoNpq-Bts8zdcj1cq-nbUNUN
X-Proofpoint-ORIG-GUID: xPh_4Rb_FoNpq-Bts8zdcj1cq-nbUNUN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3MCBTYWx0ZWRfX888Yl6s6cZiP
 M3tkHnHkJcsYmjQX51VCUANcFXgig7efl7YX6kPB3+X8reOMW8yI+kdcwbFRuG65gIItKkwc2UA
 C0XO6SPQoVnfkKIHlSE/mGj/OirEbak=
X-Authority-Analysis: v=2.4 cv=L7+I0OT8 c=1 sm=1 tr=0 ts=6b1058c4 cx=c_pps
 a=M3VJd0sitle1370pw5NXFA==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=w1d2syhTAAAA:8 a=g9XvrG7qlq7TYN72p5gA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3MCBTYWx0ZWRfX0MBPDuedsKeE
 3CoOzUEDTcVG2isA8c0vvYS0DV98dZVusdnUWGOUws3iyuO+fFzHHkcXJtjPB8YAAwGRT5+RO/W
 0Nj/xiXU6uKfBlFOtFm965d2+noxkDSffFvpPOvu99slVnY2LcLy5dmwf+PubZLvLd3Y84bSpf8
 UsZCUXpSrHU+82yKiG9kBMy6+64ba+iKLOW8+ppUputMVGnFomUTRBMpfNsiHMQ4Yc7p1lPbqL/
 Xwl65OfiUXIu4r+T6yLprYDGAdgtPd0OzhUpDD63xi63ur/NDu+Xp0YFaEtRMDUqFEtpET+vjFi
 nu1gCjN0dEwqZGYetmwAtkGq2yvts2pYGqpGZ3aSPuUxRclDTiDl8pCp1AWdYxvqpzEW3UokUfi
 qTbjPoZDVhOYh9MI/A3iRFJHFFPdnwXXoXADyQ7WkVQlR760WrwvT9MVyNlXWCrySmx5vBlOwtj
 7npFq+g0Rf1Yj2gAqYA==
X-Proofpoint-Spam-Reason: safe

On Tue, Dec 01, 2026 at 11:23:33PM +0400, Arina Kharlamova via B4 Relay wrote:
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> 
> wm8903_i2c_probe() adds the GPIO chip and can still fail after that,
> when the interrupt cannot be requested or the component cannot be
> registered. The error path only disables the regulators, so the chip
> stays registered while devres frees the wm8903_priv structure that
> contains it.
> 
> wm8903_init_gpio() also only logs a failure of gpiochip_add_data(), and
> wm8903_i2c_remove() calls gpiochip_remove() regardless.
> 
> Add the chip with devm_gpiochip_add_data(). It is then removed on probe
> failure and on unbind, before the regmap and the driver data are
> released, and only if it was added.
> 
> Fixes: 0bf79ef2c303 ("ASoC: wm8903: init GPIOs during I2C probe not codec probe")
> Fixes: 7cfe56172ac1 ("ASoC: wm8903: Expose GPIOs through gpiolib")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> ---

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>

Thanks,
Charles
