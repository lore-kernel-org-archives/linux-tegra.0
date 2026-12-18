Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797562080;
	b=jbQg+Lf1mO0/+TSfrUwPT6KZtddNDqVcZ6rC33tcDgUAsj1p57jifSQJJWZldnD0ojeC
	 Ry2V5MNMjxvzpwhMZWMco32e+CzLcosSJUd84m+WnFcnROjnpCpDhQiZypjMS4dFAd2Jm
	 XdU90sZVQtf9+roQ4EL1Lnefik6ivUKFqqo1PVVKaE9JR/+Mk1MXH/2z7Q+DZR36B46tN
	 8ALMM4itMJoSbF4oGp3lp07HhCXKpv7h4S7pxN/STC37jl4euy4oENzpPZ9HyRcnYPal6
	 FF4U29QNdrefx8OJtxlM/T4HsQvyKu9HxPXLYxpkZvYbMoIwM6qJZkB5Q6lC8w8ho3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562080;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Xtd3pU87Fo2/woEvuNRMouTpiLAwo2/L3RyvJjmqb/4=;
	b=G6JQCyKclw/XasSA8JjDcu7+IDu/UgA2/bzfC8En2DAposxM6QX1BOx48J6ohBLyAuem
	 0oxWDDXu1JdURyHkB8k1XFiPknjGZwRNP7+MaMsvFfVsulYBTYPZCuFK0ToyC6jTuKp7o
	 zvswicHpWExUgjbLgzlLoaom7zmZf/kQAaizAuG2k9TeAKWbdZ8iXo7lxjOIRiLyEmdTM
	 iKZWaW9QoOuYUc0eRZcSOa965RfmKmLNTYrNGNYh9MGhq53DEH0rAT/xuN5pZMAMPeVFu
	 hTed05nD9hYhWlWZt8v1lcGzwTo0Xf24Nw/3E6RURudnarabxPojM2gGvbb1MTn0IOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=dU1hXKif;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.63
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazolkn19012063.outbound.protection.outlook.com [52.103.66.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB1B4606A31D
	for <linux-tegra@vger.kernel.org>; Fri, 18 Dec 2026 02:47:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB1B4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=dU1hXKif
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q+5TDVxZ3PDCVuUY1F3Yef9d8FpNj+f/zfRrDtlBmfv3GICPdQwfG5cjlBmjp7y1RJ6kzuJazqEuZMIB+zitYV8hZfVJKEaQbD08UgxorabX5RZf/YAVtVgnAVJ+BRcQl+OacIsA1TEqQJNODdzDrBAwcVIZmJEvmEmVxlO30icveuYMwzZL3veHI++bJq/CtF/bfcwcrTwr9DjQSZViX/NFsQphobEX7S5w9gg4B33sJ4A8cJPWY1+s4orIYTFh09s/YvANBPZK75xeenUnd88uOEu7R9PT9R9KINiCE1aIeieYZp6bOw5lQIM9svUB1ugoWAF16yVCZ3F/GRW20Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Xtd3pU87Fo2/woEvuNRMouTpiLAwo2/L3RyvJjmqb/4=;
 b=YaDiYPuRL4qkt5Idq21oD7U54decO87OSuLB+jOcQvZtqVIWtRW29Z4hxIaYV/v+v8kX6L1Dy9PgM7Eoho/1PV7KSwZj8qrZXOxn8iSFgsBWftI//3ud22DItOEhBeb1nGaU0Lu9YA2Xq4f47w4S+CZJS7Cb5cKCwDI4rP1/4fIdfFUro+q9LVHZDcDWvHn/0m2cfzWGaPgMDMKVj6LCNtk47qsiS9yXjeBk/fLFQiVeKLpZt86M+Q/P1fk751ScaoDHghXjxLnb89GEOWC0I97V/n2dKL32AyTpeLqwlOaihJjTpmaaa7lC+npVbCIpfVeMeK/UsFirL6DCeDCIUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Xtd3pU87Fo2/woEvuNRMouTpiLAwo2/L3RyvJjmqb/4=;
 b=dU1hXKifKeuXV0eOU6w+79Ioj6J3FhbAKdsue5/ZJwUUMy4iyUNjftXgAg3XMyFFpF5s2SUmoWd6hU+QCmDeTa8y90xHyROswwvuChJYuqA4i8BO9pzEN8o9goDIYDP+GhF18Rb8IvpfhKp3z6gmqWoRWAzANmyA1E/vTH6dB80m3koi+ZHR75rmt3hEEtTX9mkG/09PGm4Zt08L/m27UmGWAsZnBbOz6HBpa/rO65fAIQvBSjclqtiHs/NlRzCQM0+N8+nn2EyFMi1Sb1Wr79eSbmXWkcwuQt35ChPbf4Ec3VZlwFZs3rS0iYfHrUxr31KEhz87lS3Btm5N4xkwUA==
Received: from OS8PR04MB8354.apcprd04.prod.outlook.com (2603:1096:604:2aa::10)
 by SEZPR04MB7999.apcprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 02:47:56 +0000
Received: from OS8PR04MB8354.apcprd04.prod.outlook.com
 ([fe80::cbc7:95d2:fbe3:8370]) by OS8PR04MB8354.apcprd04.prod.outlook.com
 ([fe80::cbc7:95d2:fbe3:8370%5]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 02:47:56 +0000
From: Ruizhi Liu <rliu0@outlook.com>
To: Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>
Cc: linux-tegra@vger.kernel.org
Subject: [PATCH] bus: tegra-aconnect: depopulate child devices on removal
Date: Thu, 17 Dec 2026 21:47:34 -0500
Message-ID:
 <OS8PR04MB835476CEA28B2390E741DCDAEE5C2@OS8PR04MB8354.apcprd04.prod.outlook.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH5P222CA0004.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:610:1ee::8) To OS8PR04MB8354.apcprd04.prod.outlook.com
 (2603:1096:604:2aa::10)
X-Microsoft-Original-Message-ID: <20261218024734.23538-1-rliu0@outlook.com>
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: OS8PR04MB8354:EE_|SEZPR04MB7999:EE_
X-MS-PublicTrafficType: Email
client-request-id: d4a59ecc-32bf-4f3f-a610-d7aecd3de2f1
request-id: dd2d0ffc-7112-4ca6-1be0-08df5cb15170
X-MS-Office365-Filtering-Correlation-Id: dd2d0ffc-7112-4ca6-1be0-08df5cb15170
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|20031999006|19110799012|8060799015|5062599005|5072599009|24071999003|23021999003|25031999004|15080799012|24021099003|260925184616899003|25010399006|4140399003|39105399006|26104999009|3412199025|440099028|40105399003;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?6UEjavUpuahrw/eV4ORJ2YfsOVk7e5g1HTQ4xka5w48tFu62K+navRdIEjZT?=
 =?us-ascii?Q?/zG5J5mSWXLuDtox+lX8rBTKEYHWjY4+dyv2MLlKuG7uTwMr9DlDfse4BRMh?=
 =?us-ascii?Q?11Sx/SnLyb0MMkglcz4obz4um5JHoE+9qgvGbGzTY5G7nEpew7Ud/qBEMTBs?=
 =?us-ascii?Q?oviZdND755azYyaBsds/kNBj8EPRntl7pNBGlZiaHrz4HGqrDsaKG8gFkVug?=
 =?us-ascii?Q?3Q7LOVOlO9pTkDRJsRme9TFK0sy8MOzF/jh6A3+9OOfbebq4+4I7i15XUea2?=
 =?us-ascii?Q?l1vbu2mTwFNY7sVETSlUwrA2f0r+8bGNYraJIewev0T+UKbE9RIFfttUMJTX?=
 =?us-ascii?Q?rjrfOL4JEawG7cNYIiHT6QIQM3WDCwpW4FmsziMIPQyAyjeedQPZhdQYJWsJ?=
 =?us-ascii?Q?JVruKPk9VRAsQbc+XtPGMufgJf/tYWjBSTKFnTGIC3V9cGT50MKCxP9xBSFV?=
 =?us-ascii?Q?MoliPtnrdZ+Omsu1nD9VZmWQwXEG3w/sIrWmNyvh3a77zOFXcuyzBxOI3djZ?=
 =?us-ascii?Q?a/PU+gclPKEYqCqF07d6yjT1lOhpoHUT/ZHrizuGL9vYuC6XhRDu++o98CRc?=
 =?us-ascii?Q?PvDuRy9eb/SCTrr+I5SwUPt6Naj7LiWZ7XYZSVMmyCKh376DiS8mk/8wVWsc?=
 =?us-ascii?Q?+NbN1QiQAFZvJLEIDr4koAt/XfWEmJ4U3NKVsg3OMTwXx/AkTLBaVEPUvcWt?=
 =?us-ascii?Q?y3v0DiwFqWlpCrttSSYRQxb+6svgP2xBqSdYVj8L5cWibx60IUZFcOYkyU1g?=
 =?us-ascii?Q?JhbFuZl/BGQbRYFsZfTfmW151LhUOhwAtMSEzMjyRp62YydjUyMpG40a8gP8?=
 =?us-ascii?Q?FllWC74ci6qSyKR9IMl+BT+V44/cOCCRm7cervgvsRHtqVQcl7dBwK6kK+k0?=
 =?us-ascii?Q?lir1bEkml/k67lygu+87MYGLkXoKKGdvHYV19B08ffccWraXc4lx7XgdCYPe?=
 =?us-ascii?Q?xuYL3EfoHonBc0cLeQPLnWWBtvrHt/gXa/23kuLdVP5UNCTL2mdBpWdx34Hy?=
 =?us-ascii?Q?wB0SQvCJT/lKg3m+6wdTfVQpmLAxpbtI9tp1W+UsaKjpu0S7mxlK8GCdbXyJ?=
 =?us-ascii?Q?i5P7DnTM?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?qb7oiV4deDxFgvLdLTHn82BziQjVsvxzjN85MYfYWHl+jxaWZc6jP7cnw67z?=
 =?us-ascii?Q?9NK2dQ+cs8hORIolvgeeXXAYhRcq32F1Gkkko7RWPDK8GnyHV7Nl0IoFuinl?=
 =?us-ascii?Q?de+QAAs4aO9XxfYAQfeqEU9M+4lsvOWkbs6X1jHMN8Vme793wn1ftOVFsdrg?=
 =?us-ascii?Q?I/drcVEKFRQ/RvwRPxi6zGxcSa8FnygXmSFffeZFCG9ojAdgIyBKud2ZBpbj?=
 =?us-ascii?Q?X+SWXZNmMzoU1FHlr/CkHU301d/yZLG9sYj5J7oXtxGOBh/Ox6p/B8J2sDH5?=
 =?us-ascii?Q?DS8RaRzG0jS7ZMRxQedPvNQGqQpBtE9qpA71bJwcdMi1jAYh4oomgf1TqfL9?=
 =?us-ascii?Q?Rn4hNTma2yxldFVCSIdPHlcOxzPZOJAd4KvjLBh/cxp5oDuA70C+PaNvCEPU?=
 =?us-ascii?Q?n6t4n1bqnXvagMSV0p5jgXJD8tZzwRxefrgQAU25bMQwStOCxfSUoTuJ6CBt?=
 =?us-ascii?Q?Eky9Xi09RnQlGP1bys3PRMBOpKWD84QntZtHEJW9JmxOxrXSeergeSiRaAWO?=
 =?us-ascii?Q?Hwsi8RfUUyIMdmB1TUuE/2PfMBMQ+dNotseW2tt+TKBngffats4aXwSPBs7/?=
 =?us-ascii?Q?jebHhL3VG9UVeq/tAe5sHYbiNmxILaFDIdTQ+hDh0WkuwiJMaS/1HKzv0Emw?=
 =?us-ascii?Q?oIgiufJltnqwkCp9C1jpA6TE6iqjFhJ/UXZ+ntFQ6XSSLeTleRe5Q2ZiNBMP?=
 =?us-ascii?Q?BhDk4weItYGTcLfkXV5BDEkWn1EDOUsmRtE1Ljg9z9UWph9uR8Ff6vxtzVA8?=
 =?us-ascii?Q?qqQn5oLxcHfMg1tHUrvjbnwxZTl8tLeN74NtQyVcm3UtcvHHyYGadQbAlyP1?=
 =?us-ascii?Q?kMhU7YIjeITDCRwZpnRve8PtOIM+bUiZZnze7P4l5HpXvgM1dXGx6sr91Vvt?=
 =?us-ascii?Q?LWadM5HvcziPVaeKq6O6NUdnfKBiEBC/ZTX3/lgZZWrJkica72XvVzzq8hkb?=
 =?us-ascii?Q?P99d8z9k8kQ1+/N/5VCqkfUq1UHE+WYz2UR5l8HxWSnm611sK4zjbHny2Jvs?=
 =?us-ascii?Q?vxYjBt/cN5Y3THNtGfcdu3OnGQNPg6F/qMRujUQERQJikEeyF9RWSZZ/ogm0?=
 =?us-ascii?Q?fqw58NTSjaRlGZWE1O6plukhM+K8k7VB0TP0N2wBcIfx+Of8Y1QPNEY5JsCb?=
 =?us-ascii?Q?b9IyJiAADr9wGiLEH8IxDF8h7JkuKtpSmylBXsBERX+340Y75MVswG0sV9sJ?=
 =?us-ascii?Q?fMwS3XeLFoEdoS1Qv654hW8qPEvwl8PYXHYRzlRZ231klqZWoy+edIb0/Nf2?=
 =?us-ascii?Q?c9fNgrOaRs7lIa1IeOa6QIqcEJBqJzUHsDjI+CteugwpUqrgsJ0Ykkj/6vTW?=
 =?us-ascii?Q?gHP20rhLRqIbM7iRFePt3cg9A/sckNphyeKDAMIQL0Wyj5TV33a0ENa7XH/j?=
 =?us-ascii?Q?nboOl74=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dd2d0ffc-7112-4ca6-1be0-08df5cb15170
X-MS-Exchange-CrossTenant-AuthSource: OS8PR04MB8354.apcprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 02:47:56.2203
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR04MB7999

tegra_aconnect_probe() populates the ACONNECT child platform devices,
but tegra_aconnect_remove() only disables runtime PM. Consequently,
unbinding the driver leaves the AHUB, ADMA and AGIC children registered
after their parent driver and runtime PM callbacks are gone. Their stale
OF_POPULATED flags also prevent the children from being recreated when
the ACONNECT driver is rebound.

Depopulate the children before disabling runtime PM so that the child
drivers are removed while the parent bus can still be resumed.

Fixes: 46a88534afb5 ("bus: Add support for Tegra ACONNECT")
Signed-off-by: Ruizhi Liu <rliu0@outlook.com>

---
diff --git a/drivers/bus/tegra-aconnect.c b/drivers/bus/tegra-aconnect.c
index f5e685199f06..677da266736c 100644
--- a/drivers/bus/tegra-aconnect.c
+++ b/drivers/bus/tegra-aconnect.c
@@ -52,6 +52,7 @@ static int tegra_aconnect_probe(struct platform_device *pdev)
 
 static void tegra_aconnect_remove(struct platform_device *pdev)
 {
+	of_platform_depopulate(&pdev->dev);
 	pm_runtime_disable(&pdev->dev);
 }
 
