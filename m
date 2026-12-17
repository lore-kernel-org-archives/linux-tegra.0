Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519278;
	b=rsNZkWiC3wvE32LXgRmXAkngfVDsz6VzXVDwAc8xLALPZ7UNebiGJus7Yiui6mNAzXgU
	 EwT/oE0G3cAjEJRG2/hNC43eAfV2HawjsSzlOVCNZ0OpKucRxXnqIvH9aRGUH4JFdt8dT
	 aYFeabFzoc3pQBXOX2c5BbE3lcg4jO6FeJo99Q5allLwal16mRy7XxlpPXcYeQJGyoN9o
	 f3xKUq5vvXXaSmdJDT2yTw9aKULz+dMy0NQILFWTVxPZtWtgvhpKd7NpWNkG8OaKxKjaa
	 XVE5fBl20W8QmiNFYp2qzFphbqepLsg5iuQTKr6cbZhjXlc4nyAUXU87JcxkmfvDw3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519278;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zmvbNr/Atc7hzwsDbG/ggyP4zMZFvZ+ifN3B/zrrb1M=;
	b=1fM2yoEVZdmA8/yREQ3qxXTQHX5t3AhXJyNHYCIFIfulxnffnG2yDYXrnUNbQXK6XTgm
	 w0YAi0kH7K+djPXg+SIfMNCohGvK+0rSROl5JsEDRP3AlmGR4KMCIn+BgM4oPd62maXQU
	 LBI7Lvi/ohovmA+ldyASY9NK1E7jf5dxEqocViZHQBtdwlxDa47QES9VXHZTaIOTOmaFy
	 zR1myQrHsksQ+GCugfF9zgm8tl117U+ac5JSBQu6YyT7CovXkjaGi9wk6wzgAbYFBihvK
	 3385q8uiIywKfeSBMduNOKTmd6F9fBfCDYkmAsh10ffa7uhTbdf9+Lp6rE16VvGsQKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IV+jUsXW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BK8T3e5v;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 821A7606A31D
	for <linux-tegra@vger.kernel.org>; Thu, 17 Dec 2026 14:54:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 821A7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IV+jUsXW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BK8T3e5v
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBR96H3464914
	for <linux-tegra@vger.kernel.org>; Thu, 17 Dec 2026 14:54:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zmvbNr/Atc7hzwsDbG/ggyP4zMZFvZ+ifN3B/zrrb1M=; b=IV+jUsXWZSUM4SBf
	sSXWY7y7KoEY5YpzWrCrih1UB7j2jYwpa0KSg6GXz5z3vPGOqDDXWypsGOtIQvcv
	mCzXml5DfP6fKuyRMFdlb70I0LJKXaHfeLYQ3RqLaLvrKc1Lk92n+aiUj1HQEMxv
	OljfU//DBmX2iMg8S2DPg+zm3VAjin/RTLMep5txQAHDmcyWOm49qvnt9wLUZrvO
	eUEFbjn5ExL+6oabIhSRF1+OwNuGIBJWJP0kldU/3pDSeFYxb3tOCrVt7gWDT8Al
	UWqaG+DN7qbl1cicUtmLsmr7ThTLenhXGwGgsVd8MOEXfAUl7fsrAmt5PDOuTHra
	SNTtDQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgjmvn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-tegra@vger.kernel.org>; Thu, 17 Dec 2026 14:54:36 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f04053e460so8274775ad.2
        for <linux-tegra@vger.kernel.org>; Thu, 17 Dec 2026 06:54:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797519275; x=1798124075; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zmvbNr/Atc7hzwsDbG/ggyP4zMZFvZ+ifN3B/zrrb1M=;
        b=BK8T3e5vJUlyywqsuBimVuwdNYRpueQLdSGrgN1YwMsBoBethlcPcj+Q7DrluZGSgU
         qTFBtBrkHDsxfTImaJIW6iP5Bz38VhRbdQIIqpiQwBYF1yitberEGIpSEoLOyqFw4Bpi
         TTOO7TPcWxQ3/y2g7CKMfFpWqeCm5gVF+28HpWiT6i3IdOYxrTC5sxFIPxx2nmWR+wQN
         sQqXCzKJRUN+kVTaB6vqsZme8NOEUstUp1vJUwId4Ss5J1CXJxbQufoKxe55JNmRuGjQ
         XYL3cPgsXzSfMF+h81JB9wOuLcxbBQANMe90HsfkKH01RTXn7hAjJHrHHTKDA/QJKYiM
         xsAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519275; x=1798124075;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zmvbNr/Atc7hzwsDbG/ggyP4zMZFvZ+ifN3B/zrrb1M=;
        b=fXSI7Yg79LL8QV6zHNn9ADF494MHqt7VtnYBw+GYb3kysZFsBit7+YOvMiIFKEO8tt
         JkLDrsi4VdqcX082Bxg/ToCcSt+wF7aa1i9EUzN8Fc8P6wCLY7G7Sj7uuXZkowtWSGLf
         V9fe6PX1zR/R9F3/HM1JUWgAsam/m6C3UqRRtRO6Jq2BRWRdEaR+YQRchUXAGeXNEOlr
         b0Lyh2dH98sOLhzhmM2ba9XnO+jKXG+epDUuQ71hpzCfRfUp9ulzws5k7tD6U1PuccZ0
         l1wWfiHu5tIhvxEqk4xiynzrBFiK48/y25IjKzQWTiKxJIpyHKbEuwoVzp1TB4zcKndQ
         hknQ==
X-Forwarded-Encrypted: i=1; AL+hErGXJmrU6UTS8R9u6rfy3LQwkn/G7Wx3S9kQBHRpfj9P7MeL8oR0dMyV2VCWqtJioNrYrEF342YJC2h8zw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGChUmsLbAiwKXv7KkF5YP3G54tSccW830VT+q9diG+5zclhEqz
	3nvISj/mIAYDnqHWX7np06r9Q/l+V2Mu2gOgRabJEmBDwlCMOflTrMVp+sxzTDjmY5pCXb6HW5X
	IdnAT0AZEAjxZHneh33/2wtyOd4fkcOcWFJb+6VsrjBktvCcMegCQXn4s3gU0cKccVw==
X-Gm-Gg: AZFdTZdWWLbPkKcEKLnyMX157QTIIw5aiSRg2ikmk77UEMlE0PuYpSiq/vEFR226Ti8
	hmeqy423uT/zbdEpCe9/j03+Lj+/dfWU7HIjJrDit7Jc0Oe79bKfG6gGVxd8VKAmDreVilq8FS6
	DWbFbJkkF80u0+MiG78K6HpMrxRta749/AHMZkEZVUMWWaNpql8IrbTGeZpwieYyr/JrtABBHe4
	NrA7NilVZ+RjGwC1bDLFCw+xf+xqiI9gUbEP9W/fmfis+y8dAH0sKCqErzSjXomw5Iv8nwG7pTE
	//RTo/rHs8o7oCZvkNzx+R3QYTx2g4Uw6UG5w1ojgkiwPo1vN7Ommc2846bFq+d99ou+PQfK4jA
	u2uEOLQ5X7eF0wUrcxerW2JZCg555P4FOGEqOaGUYsD6jtjQOHj6zqa4Z+wZYZrpzFdYwoh+mOO
	WWUpidjiXfizIXlA==
X-Received: by 2002:a17:90b:4a49:b0:3b4:402:b3fa with SMTP id 98e67ed59e1d1-3b9701f98b4mr1721815a91.18.1797519274969;
        Thu, 17 Dec 2026 06:54:34 -0800 (PST)
X-Received: by 2002:a17:90b:4a49:b0:3b4:402:b3fa with SMTP id 98e67ed59e1d1-3b9701f98b4mr1721776a91.18.1797519274128;
        Thu, 17 Dec 2026 06:54:34 -0800 (PST)
Received: from [10.239.133.197] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78dfsm17120596a91.5.2026.12.17.06.54.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 06:54:33 -0800 (PST)
Message-ID: <6fdad0a0-d702-47ba-9f90-fce0b89f05cf@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 22:54:28 +0800
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] cpufreq: tegra: Free policy-owned OPP frequency tables
To: Minwoo Choi <binast.c@proton.me>, "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Viresh Kumar <viresh.kumar@linaro.org>,
        Thierry Reding <thierry.reding@kernel.org>,
        Jonathan Hunter <jonathanh@nvidia.com>,
        "linux-pm@vger.kernel.org" <linux-pm@vger.kernel.org>,
        "linux-tegra@vger.kernel.org" <linux-tegra@vger.kernel.org>,
        Aaron Kling <webgeek1234@gmail.com>, Sumit Gupta <sumitg@nvidia.com>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <gFOvpFb-l8qTvZqmVUkPX6lsRWmY5Lr8g0ioVe3IMK1wP4zIysTd1tCeg-wMdrVLZmHsRHWjj6pBNZ2T1zCBTwiDHP1BEl2tfq-b2-KkemA=@proton.me>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <gFOvpFb-l8qTvZqmVUkPX6lsRWmY5Lr8g0ioVe3IMK1wP4zIysTd1tCeg-wMdrVLZmHsRHWjj6pBNZ2T1zCBTwiDHP1BEl2tfq-b2-KkemA=@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: IZunPa4tWVlFsgZ6rSlSJOiXBbyaZBWw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1OSBTYWx0ZWRfX6L87+SS3fGyK
 fuYHMyqyXYxRKQkTMV9pfOJ2f0Y9v/7jt1AECO4EOrOnIYie82vi0+V7tebuqmvDm8WMDXprvYe
 OMWm7Ij2EVfqN+18EaNKOA18BvnJl4ue0UhiYbZlVrhw1JNZyadlGn9yTS5MCPWWIoaszwF7voq
 5NtgZji4sjBZVXWpIuey/17acvkcP5WZZsO3ROt0ZnvkqXbcl1qKCKJ76j/jI/NHJ6JFBCP29Z5
 Cd7Ii3/4eLOTW2X5grgxpBYCJsB3qFJ392jA0JH3Ijy/d6zZlFny1lXW1WWXCQ90ouNiqQVUZ/6
 gp5F6SbaDDVOnj7fpwOMP8zNa+3bt1Bw5a8gvwm7vfxG7ftyz5vQUmqP51IrFf8GaI7zFn82sXw
 KILyTqkdYAzY07Ekdzkhx4Q9om6JENrATGVXN/QSWZZztucKxoSRCH5grw7I3+It12YA/lpyN4u
 X1t3/f75nwja5wDZCtg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1OSBTYWx0ZWRfX0ezbktAw+8yv
 ic2uyqdvlzn/9juSb7rpGXAIleNnjWs01BbpVjCM60f5M5C/9X4C93Y0vbj/O52OLynHRtluh1s
 0jVjCwgOaqfppSj3QhCBVrwupZTUA14=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b23f7ac cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=gpjc2YyebNbSaOmHYHMA:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: IZunPa4tWVlFsgZ6rSlSJOiXBbyaZBWw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170059

Hi Minwoo,

While waiting for Sumit/Jon, a few comments below.

On 12/16/2026 10:07 PM, Minwoo Choi wrote:
> Tegra186 and Tegra194 allocate a frequency table for the optional OPP and
> interconnect path. Policy exit leaves it allocated, while the alternative
> BPMP LUT belongs to the platform device.
> 
> Free only the policy-owned table on exit. Add the missing Tegra186 exit
> hook and release its static OPP table there. Also unwind the OPP table and
> any allocated frequency table when setup fails, and reject a LUT with no
> matching OPP entries.
> 
> An ARM64 QEMU KUnit test called the exit paths with synthetic policies.
> Tegra186 had no exit callback and Tegra194 freed no dynamic table before
> this change. Both now release policy-owned tables without freeing the
> BPMP-owned LUT. Actual Tegra BPMP hardware was not tested.
> 
> OpenAI Codex assisted with source analysis, code and commit-message
> drafting, and KUnit test preparation. KUnit was run in QEMU.
> 
> Fixes: 85976d3774be ("cpufreq: tegra186: add OPP support and set bandwidth")
> Fixes: f41e1442ac5b ("cpufreq: tegra194: add OPP support and set bandwidth")
> 
> Signed-off-by: Minwoo Choi <binast.c@proton.me>

Please drop the blank line between the Fixes: tags and your
Signed-off-by:.

> ---
>   drivers/cpufreq/tegra186-cpufreq.c | 35 ++++++++++++++++++++++++++----
>   drivers/cpufreq/tegra194-cpufreq.c | 26 ++++++++++++++++++----
>   2 files changed, 53 insertions(+), 8 deletions(-)

Maybe it would be better to split this per driver: the Fixes: tags point
at separate commits and the problems differ. tegra186 has no ->exit() or
->offline(), so it leaks the table each time a policy is torn down and
re-initialized; tegra194 only leaks once per policy on unbind. That
would also let the tegra194 part be reworked or reverted on its own.

> 
> diff --git a/drivers/cpufreq/tegra186-cpufreq.c b/drivers/cpufreq/tegra186-cpufreq.c
> index 549a678cf9634b47ca89747d3aece55fa4eb90a6..ebaa35666141cc82d3e3fda4b98b01aab021edc9 100644
> --- a/drivers/cpufreq/tegra186-cpufreq.c
> +++ b/drivers/cpufreq/tegra186-cpufreq.c
> @@ -8,6 +8,7 @@
>   #include <linux/module.h>
>   #include <linux/of.h>
>   #include <linux/platform_device.h>
> +#include <linux/slab.h>
>   #include <linux/units.h>
>   
>   #include <soc/tegra/bpmp.h>
> @@ -122,7 +123,8 @@ static int tegra_cpufreq_init_cpufreq_table(struct cpufreq_policy *policy,
>   	max_opps = dev_pm_opp_get_opp_count(cpu_dev);
>   	if (max_opps <= 0) {
>   		dev_err(cpu_dev, "Failed to add OPPs\n");
> -		return max_opps;
> +		ret = max_opps ?: -EINVAL;
> +		goto remove_opp;
>   	}
>   
>   	/* Disable all opps and cross-validate against LUT later */
> @@ -136,8 +138,10 @@ static int tegra_cpufreq_init_cpufreq_table(struct cpufreq_policy *policy,
>   	}
>   
>   	freq_table = kzalloc_objs(*freq_table, (max_opps + 1));
> -	if (!freq_table)
> -		return -ENOMEM;
> +	if (!freq_table) {
> +		ret = -ENOMEM;
> +		goto remove_opp;
> +	}
>   
>   	/*
>   	 * Cross check the frequencies from BPMP-FW LUT against the OPP's present in DT.
> @@ -151,12 +155,16 @@ static int tegra_cpufreq_init_cpufreq_table(struct cpufreq_policy *policy,
>   
>   		ret = dev_pm_opp_enable(cpu_dev, pos->frequency * HZ_PER_KHZ);
>   		if (ret < 0)
> -			return ret;
> +			goto free_table;
>   
>   		freq_table[j].driver_data = pos->driver_data;
>   		freq_table[j].frequency = pos->frequency;
>   		j++;
>   	}
> +	if (!j) {
> +		ret = -EINVAL;
> +		goto free_table;
> +	}
>   
>   	freq_table[j].driver_data = pos->driver_data;
>   	freq_table[j].frequency = CPUFREQ_TABLE_END;
> @@ -169,6 +177,12 @@ static int tegra_cpufreq_init_cpufreq_table(struct cpufreq_policy *policy,
>   	tegra_cpufreq_set_bw(policy, freq_table[j - 1].frequency);
>   
>   	return ret;
> +
> +free_table:
> +	kfree(freq_table);
> +remove_opp:
> +	dev_pm_opp_of_remove_table(cpu_dev);
> +	return ret;
>   }
>   
>   static int tegra186_cpufreq_init(struct cpufreq_policy *policy)
> @@ -246,6 +260,18 @@ static unsigned int tegra186_cpufreq_get(unsigned int cpu)
>   	return (cluster->ref_clk_khz * ndiv) / cluster->div;
>   }
>   
> +static void tegra186_cpufreq_exit(struct cpufreq_policy *policy)
> +{
> +	struct tegra186_cpufreq_data *data = cpufreq_get_driver_data();
> +	unsigned int cluster = data->cpus[policy->cpu].bpmp_cluster_id;
> +
> +	if (policy->freq_table == data->clusters[cluster].bpmp_lut)
> +		return;
> +
> +	kfree(policy->freq_table);
> +	dev_pm_opp_of_cpumask_remove_table(policy->related_cpus);
> +}
> +
>   static struct cpufreq_driver tegra186_cpufreq_driver = {
>   	.name = "tegra186",
>   	.flags = CPUFREQ_HAVE_GOVERNOR_PER_POLICY |
> @@ -254,6 +280,7 @@ static struct cpufreq_driver tegra186_cpufreq_driver = {
>   	.verify = cpufreq_generic_frequency_table_verify,
>   	.target_index = tegra186_cpufreq_set_target,
>   	.init = tegra186_cpufreq_init,
> +	.exit = tegra186_cpufreq_exit,
>   };
>   
>   static struct cpufreq_frequency_table *tegra_cpufreq_bpmp_read_lut(
> diff --git a/drivers/cpufreq/tegra194-cpufreq.c b/drivers/cpufreq/tegra194-cpufreq.c
> index cf493a03b6e518563d4e7a75fd9f2aab7c7b5c75..8402471e3897b8c6f61fb3f4f2badfb6cd3caeee 100644
> --- a/drivers/cpufreq/tegra194-cpufreq.c
> +++ b/drivers/cpufreq/tegra194-cpufreq.c
> @@ -576,7 +576,8 @@ static int tegra_cpufreq_init_cpufreq_table(struct cpufreq_policy *policy,
>   		max_opps = dev_pm_opp_get_opp_count(cpu_dev);
>   		if (max_opps <= 0) {
>   			dev_err(cpu_dev, "Failed to add OPPs\n");
> -			return max_opps;
> +			ret = max_opps ?: -EINVAL;
> +			goto remove_opp;
>   		}
>   
>   		/* Disable all opps and cross-validate against LUT later */
> @@ -595,8 +596,10 @@ static int tegra_cpufreq_init_cpufreq_table(struct cpufreq_policy *policy,
>   	}
>   
>   	freq_table = kzalloc_objs(*freq_table, (max_opps + 1));
> -	if (!freq_table)
> -		return -ENOMEM;
> +	if (!freq_table) {
> +		ret = -ENOMEM;
> +		goto remove_opp;
> +	}
>   
>   	/*
>   	 * Cross check the frequencies from BPMP-FW LUT against the OPP's present in DT.
> @@ -611,12 +614,16 @@ static int tegra_cpufreq_init_cpufreq_table(struct cpufreq_policy *policy,
>   
>   		ret = dev_pm_opp_enable(cpu_dev, pos->frequency * KHZ);
>   		if (ret < 0)
> -			return ret;
> +			goto free_table;
>   
>   		freq_table[j].driver_data = pos->driver_data;
>   		freq_table[j].frequency = pos->frequency;
>   		j++;
>   	}
> +	if (!j) {
> +		ret = -EINVAL;
> +		goto free_table;
> +	}
>   
>   	freq_table[j].driver_data = pos->driver_data;
>   	freq_table[j].frequency = CPUFREQ_TABLE_END;
> @@ -626,6 +633,12 @@ static int tegra_cpufreq_init_cpufreq_table(struct cpufreq_policy *policy,
>   	dev_pm_opp_set_sharing_cpus(cpu_dev, policy->cpus);
>   
>   	return ret;
> +
> +free_table:
> +	kfree(freq_table);
> +remove_opp:
> +	dev_pm_opp_of_remove_table(cpu_dev);
> +	return ret;
>   }
>   
>   static int tegra194_cpufreq_init(struct cpufreq_policy *policy)
> @@ -708,8 +721,13 @@ static int tegra194_cpufreq_offline(struct cpufreq_policy *policy)
>   
>   static void tegra194_cpufreq_exit(struct cpufreq_policy *policy)
>   {
> +	struct tegra194_cpufreq_data *data = cpufreq_get_driver_data();
> +	u32 clusterid = data->cpu_data[policy->cpu].clusterid;
>   	struct device *cpu_dev = get_cpu_device(policy->cpu);
>   
> +	if (policy->freq_table != data->bpmp_luts[clusterid])
> +		kfree(policy->freq_table);

It seems on Tegra264 one policy covers CPUs from two clusters (cpu0 is
aff2=0 and cpu1 is aff2=1, both in <&ccplex 0>). Because there is no CPU
OPP table, init sets policy->freq_table to bpmp_luts[0]. On unbind,
cpufreq_remove_dev(cpu0) moves policy->cpu to 1, so ->exit() compares
against bpmp_luts[1] and kfree()s the devm-allocated bpmp_luts[0]. So
this breaks Tegra264, right?


> +
>   	dev_pm_opp_remove_all_dynamic(cpu_dev);
>   	dev_pm_opp_of_cpumask_remove_table(policy->related_cpus);
>   }
> 
> base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d


-- 
Thx and BRs,
Zhongqiu Han
