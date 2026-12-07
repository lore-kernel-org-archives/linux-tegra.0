Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614873;
	b=ZlyB5plwFE4iKF8gaSl69PMGR7LYq1tZuocXiD7kAi1UkmJMw0xHHukbD9D3UnY3mFPw
	 q8kE/Jx4ctLeQupoV8fjGLMdgnLAVl8PkQMjpoQ5CyENQ7rAm25/F1LUpTXR/igrEwLao
	 aMfmu7NnFE1qfeCvzLdT3LODpXx0oLxMWGn14m9q+4E1NOtitELy3dFKNBgmpD0D2dh3E
	 VCk0mm0qqW17jpuk3KdL9QLpf7NZy2lHOfpDNJN8AZFTZilIwjKRDlczTH0KPT629ehJ2
	 tRc6F0zjcoheKQWwmxc+835+yr3p9OV0avgBfZnYco5gI5OkEtQ3JImGpC5dEG/x4yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614873;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Dhrmty76tU8NQGmQYy9Dlq4b58S6BrXOyHcd4EHfJqY=;
	b=5W/HmGDpfpejWyCzEO7D9Xicy9GZMMvC0wR2UYvpYhf+5thwGoNj4hBcQ2LTANWXk4Lm
	 xyrpfmD7QPqdtgnwGOlzWbpqfnkkIKArtAc1waflyDOsYYyMKP1SQw98pv53QwL+2ebS4
	 lhCmOZ4y8GxmurGW/t/nzZbB4tImKos7sgSkDzlOqZCLphnayV7cfPLSzghCAGgXMSZPO
	 QvLR4PZo9PFrb+ycsCXEFGYzOuu+mxBtmLUBkwXvk1N4r1xH11rfDzqqLvyzOqGEDWGrI
	 uwBM6nf2IDg2ctqwXmarZJz8zjAM5XmnMh/nRpFm+j7k4HaiBa9TvzZn+ww6p9p63LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=CM8usItw;
	arc=none smtp.remote-ip=115.124.30.132
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0825606A31D
	for <linux-tegra@vger.kernel.org>; Mon,  7 Dec 2026 03:41:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0825606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=CM8usItw
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796614870; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type;
	bh=Dhrmty76tU8NQGmQYy9Dlq4b58S6BrXOyHcd4EHfJqY=;
	b=CM8usItwjdQJizl+RBTvOwyx8bPtXcFF9xEWGjBSY4GfDI08sPE9y7Jsnb+9j/hXviXeT1cq6CSN5qMJtLm9ijuJTGdQj87ZlMb41K0jsxeb7FugRJGMudHRx1pjpeg7WgOXH7XtPrvMgSG3cEFzSQ+S3nzPmFA0jBFwbuT+2F0=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R511e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=5;SR=0;TI=SMTPD_---0XGN7WPR_1796614862;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XGN7WPR_1796614862 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 11:41:10 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>,
	linux-tegra@vger.kernel.org,
	Kartik Rajput <kkartik@nvidia.com>,
	Arnd Bergmann <arnd@arndb.de>
Subject: Re: [PATCH 1/3] soc/tegra: fuse: Fix NULL dereference when APBMISC is unavailable
Date: Mon,  7 Dec 2026 11:40:59 +0800
Message-ID: <20261207034059.111890-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179660855921.311732.15227076131493093625.b4-review@b4>
References: <20261126063057.3245315-1-jiangtianfeng@linux.alibaba.com> <20261126063057.3245315-2-jiangtianfeng@linux.alibaba.com> <179660855921.311732.15227076131493093625.b4-review@b4>
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Thierry,

Understood — dropping all three. Thanks for the explanation.

Jiangtian
