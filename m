Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796233496;
	b=JL6TVl4Cx4BCndzbCI7xHITkFhir2uKt/UBJ0XNWVn+sB4mN1EXHvtOLw0ih/Dje26wM
	 fMXYKZPjgbzkEcVxC/MDBlPHmyr9I7RjtgtGly/yzyDRG4tF4GG1k7f/mDmIrTFd1fhLG
	 Tu6grqXPlwA4UH0QFXi6wu4D+NvxlbXuCn2j+Hc75K/P4iUaAOzQN7WgwJnnSbuWlKBDV
	 n5XC4eiQxTyzCP8Zz3ZJvvo4O5/K2Z123jFA4AlcPDD9xaIZZPRs4+FIiko1rSUH36U3z
	 GQGq+Ja8CO/MJlc4+szh1Rbm0XWD9VJRilhTTtYdDfniXn1FYwRZHHbtNyDy0wwFVTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233496;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Reason;
	bh=qTW/+RHqowbXnZLJSKufTmZYACfIYtPcidLo9hSLBlk=;
	b=kjBRwDt4moAGkmryc5TEuMMrlDMn0G7jN4NIt6VAp8xdaat+y62nBJ/UcLmWTWQY2jWT
	 oUKdwvmqFHaS7agXEfdfg4LNxYR6zPUowv+LwsWx9JPNC9dk4u+zOqp2LKyIdqDQDtUoQ
	 MzxmSB6qIWoHa5JUUH2AER2AqquWNjZanz96+azkiz64UyNCpbw0jXlG7l8n09ZfSxfmU
	 +RbrK9gTp52fjSZbx/UjkwL3q20L1qSDkhfli0GzZq9vQzN+uHiPzhU9p8r9xka6sQ438
	 5rBlFHPD49Zvl0tVXkuxg9b0rochmqxriL6l0i9MhLRJA5PfVokepUVroxs1BNS+Img==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=e+qQyEHS;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=mh1XPwFZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49DDA606A33D;
	Wed,  2 Dec 2026 17:44:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49DDA606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=e+qQyEHS;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=mh1XPwFZ
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2FdTuu824426;
	Wed, 2 Dec 2026 11:44:16 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=qTW/+RHqowbXnZLJSK
	ufTmZYACfIYtPcidLo9hSLBlk=; b=e+qQyEHSMj4nguRlMnPc5emFjcITGnvc99
	iZhCIOlRwY5eCVWjMPAJathyacjalmXxynwwu05S4OJUgY5V50FCl0pN+RTRQBAl
	yn+L4KQZdHex6dwLPMMnmJmBH9SHZ5kl/7kCkx7uQ8TE1JCInKRCPpMYP1FEZVV8
	K0zJ4VVXMAphuSKdtML+59HuSJ8fuMcNSUD2f1IUpBUP27eLl1lkxXhavyAX6syn
	ZGgOX6cpeoYNLb/S37PEYZRFZN69pnp3mwd+g5ddivPwdRfFDwoOJ7PhJnUSLHHa
	/tbCQXEvB5AMAmFIn76B41ojXSR7bC/2Tkfdj/Xdlt56t+tthEXA==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11022077.outbound.protection.outlook.com [52.101.53.77])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4ja81fha63-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 11:44:16 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jLuwA2kPYBUQ3JOgsT6b55TCEVRaEVR2MCpVJaJNzWzO4LuLdWt3FbG2nn76E3LoCjmsWtZ/oG5VQsYbTp7zwdtVxHoeO+pULvqmI35SSZDDSc+457Md7HINkqwALhZvQJiAzRlXlnneg0qLjE7CueVrnzY4dTbbI5cREwAXy4gfNo9PDPK08t1Md2KxyWWxb2LggBWCIZ+dgOiCODVSh+T68ZcEehWcuz2wIS/proBBqy1nqabz4DSDO+iaiqStEObJYi9RSDT5LsElrVEhGlJsXDDUYSx0XXnn3GYyhX3vKfBeru2eJnez0XCCP3lkZbwU/8p5KOduI1dOC1qeEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qTW/+RHqowbXnZLJSKufTmZYACfIYtPcidLo9hSLBlk=;
 b=kSkPlfoohomQYnCmDTlR8sr+8TlyJ2qHehXrqIFl3doczPTaz6Emw5BzJghm7jwIkeq9RGkLTfRwPRo0rrGpyb7VaXmQdTtJi6PdEZXOh/T6+JFT9M2fFZrJBZxUlZQi7uXa3eb9HHiu+0KBPgINgB3IVIkoJf+ruKlplSCXJverYo+iBLg2EVWMvq2cxJ9pkfcfda1j958SIAU7iW7IsdRhNkOE53Wrb/1ySuzWUfIyt1t2rdsNrebb3grw27LxClyp5qLXqgcmd6zX9CCaFNc1GuckAf5liSALfTYm8exKzl9KedtJFLxBCAWwZ73GRfLotKI38j6k9L5fQSIDHA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qTW/+RHqowbXnZLJSKufTmZYACfIYtPcidLo9hSLBlk=;
 b=mh1XPwFZG7zKqJxiVjhE0wzCU6oDUziEWho84NZHENoRV9gWpIfJ18T+ydvZd+YA7NXVscZMK1/CjJnj/jQVnOni6a/19jQ3RIsuttg/TBV76vqMTxRe9/D82kns6LkJ3JjygedmCr19Hc2G0KwMUT9XFXEJAP6BxC3UUmPRk2A=
Received: from PH8P221CA0063.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:349::15)
 by IA3PR19MB8590.namprd19.prod.outlook.com (2603:10b6:208:518::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 17:44:12 +0000
Received: from PH3PEPF00059616.namprd05.prod.outlook.com
 (2603:10b6:510:349:cafe::a6) by PH8P221CA0063.outlook.office365.com
 (2603:10b6:510:349::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 17:44:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 PH3PEPF00059616.mail.protection.outlook.com (10.167.243.20) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Wed, 2 Dec 2026 17:44:11 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 033E8406542;
	Wed,  2 Dec 2026 17:44:10 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id E3764822552;
	Wed,  2 Dec 2026 17:44:09 +0000 (UTC)
Date: Wed, 2 Dec 2026 17:44:08 +0000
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
Subject: Re: [PATCH 3/6] ASoC: wm8903: Free the IRQ when component
 registration fails
Message-ID: <axBY6CM1WGGyzaUl@opensource.cirrus.com>
References: <20261201-s2p-asoc-misc-v1-0-eda774714731@mbzuai.ac.ae>
 <20261201-s2p-asoc-misc-v1-3-eda774714731@mbzuai.ac.ae>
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
In-Reply-To: <20261201-s2p-asoc-misc-v1-3-eda774714731@mbzuai.ac.ae>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH3PEPF00059616:EE_|IA3PR19MB8590:EE_
X-MS-Office365-Filtering-Correlation-Id: 88e36565-43f5-4a35-f717-08df509bdfcf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|36860700016|376014|61400799027|82310400026|23010399003|10067099003|11063799006|56012099006|261021121427099003|261022105027099003|261026140227099003|261009223027099003|261028144727099003|261102123227099003|22082099003|18002099003|16102099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	cTCE6jxB5XQkIaVxutopZD6o+w+RrTZgBbQ9moDPm0gi+RrquOZArmwEPEI9jfhLCUxhwL4CN+n1I+O6rvWySNSnIabiwBLxjSke6Pf+0NQw5B/ZsgfTyBzjXnUd0n8NgIWQMy9EiDorTQs+wzellP3h9bCHoBaxuxxI8pEpTwKx9g5XAxM0Yg8m7lTwkfHEWJ5aKgb69D2ecv6VQelwGwfdKggICX9IC4eg81Hzxp7HzCsOvB8RW/FBQoB1RruT8HxaymHJsnto6ZxNYPmZJr+xfsmUSjDQMHur76vG/YfFLtfPoNfn0xurF3MyH8+NIcYSCOehKt0Fzw4x6tSQxkihqqqPfJL1ckJKS5wW7dDG6SRPPrt+xb6rEuIbo2CanV/0sPCxtAYt9AJJkvPLbl2pv2JkO14CGjgNwRqJa9e9/hYkZKMfVXWyTs+yY0uBU9Co8g7ibd5wpjkwhINkisyhU3pnGgppfV6g1sksbEmCEPtyewR7D5jxnM/Dr/RoQC+SDwu7fos+RlfxP4hmSBuUNrvjTqKCUdGgEZwx5G1U3xyfc/O4N3BitF3wt7BiHlLaiWF2y2sGD4TLLQcgjmr0+HWJEaC9qmaQrygJKV2B5uxthjfmfUMwBev1e4/ye9Bflp2UH6ZBeKaRXcEeDGWqE9oxAajKPEhbcFYvJf3oSjQyBhdwH175UVRmh5Ei
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(36860700016)(376014)(61400799027)(82310400026)(23010399003)(10067099003)(11063799006)(56012099006)(261021121427099003)(261022105027099003)(261026140227099003)(261009223027099003)(261028144727099003)(261102123227099003)(22082099003)(18002099003)(16102099003)(4143699003)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	6MCEEQow2rp39RuBn12+NTxdPlvqvSdxMClg8BTWreLyiYab/ROEWWKuVS9OAZYBo71dY7nANrWlsT0UDAPifpBty4Kj4J2Vqz2Ww0WD+riioSCp0z94Agjofe4/80B+0ZqZ/nyRhXI2dwutlEaJyMod/8H2UVUIVin0j+1kaBSSwoSW0fF5ndcx9rV1ikXT1g+HTPkqdBY8E0g/rnOVE7Iez8ImB+ahwq88o0uUy1/3QMedNqKPLsn3dctS5JDagxd1Tg4rUiQf08uCN5uGVMwtg1KnDIKpJwiGSr8Fs/KT0mqb3jEvZZ9F9HU7TuDFk9knyRy+J8btMwO63U+fs/yCbMn87XVsLVHuT0EQDSvny7aReO+ynC1SiylgVU0RXZgfeGWGWAy3UYhLqkvgCLOTYi9Gth/znD+LTJ4qxGlPylLNxSKdUvJsDI9r2QNm
X-Exchange-RoutingPolicyChecked:
	R96uFZzQPzcTuj/AgFLUFagkJCIBZHc0jdIibQyDO22iZBpzSrLQfGz5mkQ62SqvTIq+kibA5hrqj3gAOiDt2CrOsozYgnpxFzoHNsrwQrON1A6Yayl+29SiQjV5jPVxVGBVUF/2GJyt1pVqtioSXtCxZFTeo+Xr+GGhGvYIpN9OJ5cyVDqzMpIuTemoYiavagSrSWmHuJrwp3ITGVqoqAOEEJTBq/YV5W8V9YU8gang5+8aENjCKzY5h4cmBsaCKhV48qOgD1yIIDunDtwABcu+nxhZ7ouFU6uR49IqxiTxqo+U+WgiK6XdtmWw3MkhcUybU+N8+DXZscGyA8Xhag==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:44:11.1951
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 88e36565-43f5-4a35-f717-08df509bdfcf
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-PH3PEPF00059616.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR19MB8590
X-Proofpoint-GUID: ToyHXGqeP5oONsUMb9sO-UIdsgScwHoq
X-Proofpoint-ORIG-GUID: ToyHXGqeP5oONsUMb9sO-UIdsgScwHoq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3MCBTYWx0ZWRfX3nUKqd/zn7Pd
 z7SmrF/zQJuJYL/K89aDVQhaKzKcHBjHYaXDHBDhogRu6AzKXnlmLm88HOPATmOpOADme0RtQ2D
 9mr9a0FZvkr8kfBGBQTDSulElUroh7U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3MCBTYWx0ZWRfX4IEuPmFbhm3/
 ww7LSwwtIy9PLq3SV76Z84yE/TusDiFJULk3hvZBMaGqiin5O07IjrflewNSIowWKrCvH2cB1DA
 KQAn3/wzrXBht++TTHfHqT1G5aesQIdPg8DUyY1J7aIvgjLle4gb2poaRTqJBCOrhjI0g8c0UkP
 +soz5f8QXWNImaMQdDHmK4lVF6dlW9OOrYFJmNmh1Hn92EsJJm7eANCrhInkKMzVPYfnNUAnsrL
 ZUyduvrkmae/o2TaqX7zZGhi2SE7SFLlIXj8HusilSUBMjDU2SR0we+6/O+LzkQT1ox/IPtcdys
 nJHccvohK/oMukR7lPbqNyfH2du6qmyXEC5YTUNbthXgJ7jhUwKO3t1xanvnG/jn39PBRi7UI9F
 AwoByhTE0e9wGazNk3wFXpCcfHs/bSWGyXwo7qyTDPy5mLs5Bo+UnlT+k5yCtY0DgB0xmWXnNus
 dFgdI48TVJV5Yvr9k6Q==
X-Authority-Analysis: v=2.4 cv=S7xMU4sP c=1 sm=1 tr=0 ts=6b1058f0 cx=c_pps
 a=xYKeb6kGun7gsC6lRUWGfA==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=w1d2syhTAAAA:8 a=PuVBb1GQylqO8FHhjeQA:9 a=CjuIK1q_8ugA:10 a=ZXulRonScM0A:10
X-Proofpoint-Spam-Reason: safe

On Tue, Dec 01, 2026 at 11:23:34PM +0400, Arina Kharlamova via B4 Relay wrote:
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> 
> wm8903_i2c_probe() requests the interrupt with wm8903 as dev_id before
> it registers the component. If devm_snd_soc_register_component()
> fails, the error path only disables the regulators. The interrupt
> stays requested while wm8903, which is devm allocated, is freed.
> 
> Free the interrupt on that error path.
> 
> Fixes: b7c95d9146c8 ("ASoC: wm8903: Move interrupt request to I2C probe")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> ---

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>

Thanks,
Charles
