Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797405394;
	b=Hj0buhWnu1O57ZQQeLJZH0+DWCjkwjxzKM8Oc38iQHn8cZYAHc00ofIYZyuSOP45+ypf
	 xVawzdAmug0YwKZeIO76N1VvKhc17yyBByek7xByDpJdfK8NxWGyu+GTWVmIUfGLEj97N
	 E7eMI9E504XA4e9yJQPCDemyyZ1uLyIpWjpdx1HjNFatol98iX/HJoQMWi+D0mk9jTc/m
	 OzQm5xAzFEdAtKMzzjobELBCFmK20E8VPgORiF+mJxA9BH2mhPy6l0SDeIbrM+piCJO0v
	 YTbSYtaBJS/zfAXFcqXjKFyWo2XyLARmzYEqwxh9uOzlTjn0BFLHvz252UhkXW6VeAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405394;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Kkh60HSnLhf2F8frW6vQeabmkVivuoxbNQdCjY0t6uQ=;
	b=E+h61HEzn6M/CBAP7kOlEzpG9eW58gDwJgRY/UpJN9dlHFYXDQw431kzpPJPamqTcJWb
	 uTBgKkEYwJUEO/gGrtPohmH168V5V/ZWyRpmHEZCgrc1mrETAQ1dxHfR6YVhsWt8EFO68
	 HDtG1J70GW1c6Li12QL9vXBAV2lAfBOxCsVNma/ERuR1f7/gKOElFA9LjqwvHCh8CVBfn
	 EgDU9tRr4GZkf8Zx0xUQ+j1bwtlaLo1Ho8l1EnaCzAeMc1wGKkoPhOR5NvANwiLR+/PGE
	 FW8ghhWjkbOy4wMOoMKmCyD9iJiKzL9jIgtyh7jGbmC5fUZxt91+sAcexdKJduKAwqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YmaajG67;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.28
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011028.outbound.protection.outlook.com [52.101.57.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 918A5606A31F;
	Wed, 16 Dec 2026 07:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 918A5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YmaajG67
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bJ2EVQSOg51fw6hSIScPDs1JE6j1bmbT0Ne3zIIFa5szztT93jPmZDQodsrlX5Q+thkIxO5MVH+DckJB7gMMcY1+Llkb1yTaAsY1aOZXgztWUV7eqEoceuT+Rm9p2JDpcA3Ikcic0MHggBzpHFuqAujhZwvKJnpmA2g3T2l0/5pHvv29zLsSUHVjXqe+cDr8KcRgS/V4JCZbDCwODVUfsgPAgyaMn02mXumhoSclLx3BW4+WH4Amuhb26vSUOMd/vUW39x2mMyzoaCwmqLrTUp6Y/1MOvSUtH7iNaVAMzoETtVqvyc/+7DUvlqcIpmjkqjNHuknmm9qwdvtnJ1H1Xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Kkh60HSnLhf2F8frW6vQeabmkVivuoxbNQdCjY0t6uQ=;
 b=DzUCY5cUvoYBrKtHfqiHXNU4GTxK22QggWHAOAHcDdhpN++mcx5Y35VcGn/8w4Z4bFwBW49JYF2XXm/3rCLaNklwwZRSeu4Wz9pjIV1qj4XkspcKeeV+fTCKFO9a8ysicsnK67+37vai/yY75dwco+EU5eDCbcVE8ajABJ50AmF2eEuEutLfhC4RVkwgZ1a0bA1nTAsFQAC1JHDTe8CSWN68kXhFm1ReXRZi4MkEWBrF/ki1zJHdaWSaat0vnirYzA7OibLWGiQfvpaFD02IAvqXidngjq95YBpMGqZ1s9gocFDWd8rePL+ypoHsGwhYZb3h8LhmD9z/cjNhSM0FrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Kkh60HSnLhf2F8frW6vQeabmkVivuoxbNQdCjY0t6uQ=;
 b=YmaajG67pfkps5nWcrYpt0D0GoaZDiP/d5fQ0pM7zu8SdwC3067vxSxHpvveje682K5uPDnzop9OHrRRRgnFAn3PkC6oZn1O3EvOhP6iRC1C8Tm6gG9+9BecDkuA/RaSFk5Itzn/AyMSjDiA4kgPusZ0ffpw1yRO5KA+dGafAqJ8OUHNLyz4xyBaOATfjvN1B4joYKb9DahUQjkLdTZ7u0/AL90e5fOOZ7WLxmZkdRT1agGAmx68GDYXCa9tXI4EJNUjO2oW9cpB7Sxl0TdAQO2NdjVNz+SyANApobfJjU+Sq+dMjNh2ppM50ntYGZpLxPyqMEh9xorBSn8iWiUi/w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CH8PR12MB9815.namprd12.prod.outlook.com (2603:10b6:610:277::13)
 by MW4PR12MB7360.namprd12.prod.outlook.com (2603:10b6:303:21a::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Wed, 16 Dec
 2026 07:16:29 +0000
Received: from CH8PR12MB9815.namprd12.prod.outlook.com
 ([fe80::1592:590a:e527:ca24]) by CH8PR12MB9815.namprd12.prod.outlook.com
 ([fe80::1592:590a:e527:ca24%6]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 07:16:29 +0000
From: Prateek Agarwal <praagarwal@nvidia.com>
To: Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jon Hunter <jonathanh@nvidia.com>,
	Prathamesh Shete <pshete@nvidia.com>,
	Prateek Agarwal <praagarwal@nvidia.com>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/3] Add Tegra268 pinmux support
Date: Wed, 16 Dec 2026 07:16:27 +0000
Message-ID: <20261216071627.1432918-1-praagarwal@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAD++jLn4xM0C3FdkRzXHWWGk8eKU5XR9npwb0eBgAG0Kx4mvhQ@mail.gmail.com>
References: <20261119065249.2425224-1-praagarwal@nvidia.com> <CAD++jLn4xM0C3FdkRzXHWWGk8eKU5XR9npwb0eBgAG0Kx4mvhQ@mail.gmail.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR16CA0033.namprd16.prod.outlook.com
 (2603:10b6:a03:1a0::19) To CH8PR12MB9815.namprd12.prod.outlook.com
 (2603:10b6:610:277::13)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR12MB9815:EE_|MW4PR12MB7360:EE_
X-MS-Office365-Filtering-Correlation-Id: 4a96fc82-ef88-4733-13ac-08df5b4480e2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|10067099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	xAm16KpPSY+eVmrFxfJCqRp46pj1Ni74c7DbDj5YQJLiFGdVy8ZfhDl2bE2MHNkjy7T/vR9JFabtWShpJPlZViQ6JupUxlhaVV70p6TU6o0u1eig6wZjsf4udVm58NRr6TC2v0mkUUpMcknTYE7XcyNJJHMfEm6zeIz0NG6umBB8ZhdrzQ9phi9Oj7JspH7HkG20V/edpalkYt92YjKKA4tGuFJzdor7sFYeRj1Ydr2lI0eJbMtQC1CWBbl8Z8Z5L6nvf4Xe1DTTI7T1gi1jNiERvsG1wZJocSzT/eFFDgQQUPMSUTzZHVIs9mXQVTyVAlfBSoqo5gTjouHz4ueRBdIsNUYoaewtSq74u731pcjMa57zH5Zi7E4wxizYt8iPtllut5uU4DmWYOsAMYcxODzpl6Ew02whOO+QobJA94QCao1nFxQcxxQaa85MtGDnxLTdi/kjhLeMT3VWNA+K7C/8zxtr2PtR/dF+ZVYzefNuIs5w+0GMMoABh0zxodHiFQE4QL0JoZGrGpXgWlK+faJ+ypxej613Dhn+faO8as+ml+I1sEOr6F91y9pYi2YCaMuZ8czV8HKypStcU3gkcfXRILornTusS346Y623TsI8ooEE6YLdof7rlg8ha6jA/y7Saf3TMfk7sShi+5IEmC+pmAqRsDfPnSHXV0ZiPWo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR12MB9815.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?RyA9od9neIeTDOA8iZLuZ7qUK+QT7ZU9DX0jwoOctoFtjeJnSB4lM/3CsUvO?=
 =?us-ascii?Q?b7AV23/wqBehvaoe2TeZ22EY3lNSOn2pZ4jGxlNfxzzlRiuNyY8NJDgGKe3u?=
 =?us-ascii?Q?uo8YKZx/WlM8YBvvHa/lFjgW5N4axlQYGw58MoNqacMopSD26dCJ5KsFHBQE?=
 =?us-ascii?Q?LJJSx3kwkjM9bLCyqaIEbQUT4fsPw7JEXTgoz3SAbzj+6edg7O2tKQJ7y81F?=
 =?us-ascii?Q?YxfuRg+G/oQlAUzRZPMiLUQdAor5+l+ftrmhhljPOLo5VAhnjnSW4WLG09NZ?=
 =?us-ascii?Q?5mNIM0zFSrofWYJ8yoLcpqCoLxKywd9/Vc5rupCbryUeXgza1Z32GcLWEDHc?=
 =?us-ascii?Q?bjZceaY7W8NnPhdtd6U91sNFNqnjrFIrqc2V2fHvJuBilJ4h6hE9L7miUWI2?=
 =?us-ascii?Q?Exa9cCd6bwJLtWTBZGEz/+DSRXAtD1EK9+5qmVnoeHrhH/Bj6R8mn2ajV8rC?=
 =?us-ascii?Q?3IsV3J38hNhGktqrAXFShG3DQbbFGYQtj0ix1F/cDYjqR8ver8RRYVBDF3hA?=
 =?us-ascii?Q?SG9dXi/OKO05JJULzCIbi3H7Ero/+gAvMxPvBA8ONVvy32yF+LfGWl6S1kvQ?=
 =?us-ascii?Q?d9pfzj3EXMnSKwG+n5jQZFE6DhSkdDA2nNR/ZziX0M0s8oZ6EBK6Eq5OJU8c?=
 =?us-ascii?Q?5SyHm/l1OeYCBK+g9Avo1KfH1H7RlfG7py36352V+6JdSBfgjAAdZK4/zC4q?=
 =?us-ascii?Q?QdnaYBv7eENglhrs6SGf1Mp4F/ETaM2egIy/mrKt6Z9XSSTbyGE2Mb+M2jtd?=
 =?us-ascii?Q?hBDe4ZNUfmDA3NilI1ly/trhRzDmGrfc/ZfPD3TOysrK6aPrWxWUVTnse5eI?=
 =?us-ascii?Q?TrYdJkXJC8B5Hqj4HLioTnIA8HJRrxQKM0PGJ4V/8+vDWVeRdjdsI/qQmYg1?=
 =?us-ascii?Q?azxAUedj6GTXrXhS2wfH43oCf095+qFf3hoNfaoPwbjkwFQkhlu4kdNCy0qe?=
 =?us-ascii?Q?09iW4eLWvGDBClEn7tXY6osQ+kB+OmAWB8BcKYp8j2AGgfcCteF4zcIpJGUS?=
 =?us-ascii?Q?n3C6b3MK/8MZXXt9fFqkAo8z9EHhV4zK5V0SlhBurqS7HW6cUibAd2VwU27N?=
 =?us-ascii?Q?wpur1ErfZPxfXih37vl3bH+PanV4jNbGXOLR4SZFlm9mFFmxeQJoOUA/TnJ1?=
 =?us-ascii?Q?sBeJqSuWKGUJnpLFzMjUmp3HT8GZhe4oTfjtkjFGpd50fbgxGYgC+DP0/VuY?=
 =?us-ascii?Q?ZdU38PAW+KXrwAbkM87lrkcTDhifi+ftc58duU3rW5Di+zET8ZJx9to0jUOg?=
 =?us-ascii?Q?iK2S8IYXn3PiPeqT89fkN4xHfYA+exo4ncIHl/+qUoHKcQwnk7GIr1OkJY8t?=
 =?us-ascii?Q?O9SisAduMDjpYik0y9RLBC0akoR/cj2p1wv9JLj2M9AVEdZCJRK+o0ymgH3q?=
 =?us-ascii?Q?tF3w4t3i8LLIbsBUEA4iuVT0BXSTNpAlBTozoCYGzGO18YTFq+DQSgoxaBfP?=
 =?us-ascii?Q?Nt1aBml4RBEm8RCmvI/rr4wzfj7BDRFCrXKbA0yZqQQ3ewx/z0RW9G5uN+uY?=
 =?us-ascii?Q?xT03VTkjmEKHbzMFGaw1aLe3bQM7aj3bMiFsgREZMK+nlyaVtsClW4sj5vwK?=
 =?us-ascii?Q?lr4BLLUXdsLQOZVW+CCrVS68gI9yG30NKm165WocgINQKd39WqsjpjSoiumn?=
 =?us-ascii?Q?wpig0i/+0esXOnfdUJ8/enHrv4UyQOCqGS4ph3Qm8MrB5Sp3V+3zn7PwwLP0?=
 =?us-ascii?Q?0IkUQOVJBIIqZkr7IfDdpGClE9lhGqooJKzKH9aFroK6xc0PcgdeVtrHSZR+?=
 =?us-ascii?Q?hFODo2AvKw=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4a96fc82-ef88-4733-13ac-08df5b4480e2
X-MS-Exchange-CrossTenant-AuthSource: CH8PR12MB9815.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 07:16:28.9371
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cDTmLRGKg7PgjEoJ4CUCGrx0+dtLkVQT+lkL0jdiy+t1OSQOZbZ6RwJuzCnia3XaHvDJIZr5yoUX7f59ccFNWw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7360

Hi Linus,

On Thu, Dec 10, 2026 at 2:17 PM Linus Walleij <linusw@kernel.org> wrote:
> The v3 patch set applied!
>
> Sashiko have some moanings on the last patch. Look into this
> and if there is something to it, follow-up with additional patches.

Thanks for applying them!

The Sashiko comment on patch 3 asks to set rcv_sel_bit from e_io_hv
instead of -1. The -1 was added in v2 at Sashiko's own request on v1,
and on Tegra268 bit 5 is not an IO_HV or receive-select bit, so wiring
rcv_sel_bit to it would program the wrong bit. No follow-up is needed
for this one.

Thanks,
Prateek
