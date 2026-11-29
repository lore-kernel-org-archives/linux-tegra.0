Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795949275;
	b=ptmtDtb17GWjeSi0X8MmXPQC0nnMoLLsYRPaU+/5PqrlIK/ogHBChqA+r7D32M8EAxpr
	 zCATb4KARV5TxtrL/zW6P240pMtlogbYXXWtPLG3B4yJw9JTcDkRdJi70FJIMzW56PtLn
	 G1Li7LJrgrXyTXvmlrDRWn7t/q2qbsEXrWBR8gwRPvfkYYHXkh5V0/9XLt4ZxknOdw2Mn
	 cMno2DfOtbT9WlMh9wSyJEqR4Vln5ci21JOM9GWbBidMd0UvKurxsFEbrmxKvBoLjXwHN
	 wLYunu3GVm2jf7xvx6DA4LFoK4Mxsb/xVVtO/jWmq/6BLwEwcN1QgCX8lNanEygmbJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795949275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=feG89iBHqn4vEGVkaWia700k6TUfC3QeFFCdIzcfItE=;
	b=XWXgunwbNeBjtMRAxC0OIZdhXlDSRRwUIU7zje1kb5zq9wFQbDeb3AfG5B43MCwCsCRf
	 0OooTM2rpTBJnbeRJpUWbPOM/mSAQq4GPe9xLOT51im5BsfJ3xIC+RqdDbPapIhcuPf/W
	 XQ80y5vj+n1rz10PkaScGJe2zEIVI07c2LotOPJXcXnz2eS9IYK5iCfddm5g6hRNywE/K
	 hhhAv8aCjmRShA8RvLot6pe+0Q7Kr5AIk2FHY+cvBmUeM34hdtpCrsABIomBYCMY6uGpa
	 pv361g2lLblj2A25a6lpQSwGV/YWGEi5AwByGHJNM3Sb91032o0vmWtzwRxDq0TskTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jF7I6vOb;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66CDF606A323
	for <linux-tegra@vger.kernel.org>; Sun, 29 Nov 2026 10:47:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66CDF606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jF7I6vOb
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so76636395e9.3
        for <linux-tegra@vger.kernel.org>; Sun, 29 Nov 2026 02:47:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795949274; x=1796554074; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=feG89iBHqn4vEGVkaWia700k6TUfC3QeFFCdIzcfItE=;
        b=jF7I6vObpSARyPcc7GXQkfSePqjpVb2TqCe/GP9cPcwE5p4THj0mcgato9tvt2MBS5
         hOJPC/Ua8oZigGqUwZJLbfZxcKWTF+PGic7vbBmzpFYyZyzUIZobNXJ2AC+RPJgLET5U
         VJP2DVyzjoCBxH6mYf5CCgwXg5XihK74BpySG9Tfxd5G1blNLSbJ0eQ8ZKDNuo1bG/nW
         TP31FAv1CBtSQB5Rh1v1sTwyxQjXZ3wfITZ37N96TfBW1uqQ6E54Q1KAok2eUH89t08A
         tayUvybcBAUz45EH2EnBBMLTwuq6RtrZdUmNtrTCWgXhgUz6Z3SOmcacA35hDUNpwcPO
         PBBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795949274; x=1796554074;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=feG89iBHqn4vEGVkaWia700k6TUfC3QeFFCdIzcfItE=;
        b=TVrXE8CIXql531u791JNOAckEMTWrO75SVZS/JGovlX4v6fjOsx4z3brW3I07d/y6z
         902GLiLRQlEx740SX2kdR9TnfNVRmAkJNUbuCp5GmG3fnNsonQNqa4Ecbp1q6WKCNY95
         6o+HqF5Yy2xabKt7Ut6X3EaR90i/tY7t0SRtCYwBNb6t79ICnkSLXxFlGMW77XbK96Ah
         j+YOwBaAzZX5/TigXoWYx4LwB8OEDMIzFUbVmIrfL7coX8NVDmRHU04hPHtdWxdCc8ft
         idmSSL4Fo8jyoRJ5Wb9NeLw4J1zQMT7VKzB/5lxYmiGmeqdw11forZn9xcKw48jwoH+y
         0v2w==
X-Forwarded-Encrypted: i=1; AL+hErF9K2RkUQiRylcTwb5Kna+uAA99vB6jbdb5YQ9kphAorhf5YLWpEBJLYOcJhrlGGmnJmGMqUqXhPdJLMQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8W7aVDlGTRo/Vb3MvooKGpXnY3wx2OrTxIH4zQBLxAHCTqMZ9T
	cmhSO+yAKD/cC/pbhjyYlrj5VrnqTFogDRrdXOnSxGmOCIIKV5TKGCn/
X-Gm-Gg: AZFdTZdjeSro0aCcNqGtaBtdAhpdghwmvWirmqynv0Pc7wm8zN/OWXoMloIkEsr2E3r
	53vhX4puOokh4lp06WeR7RXUx9Myu0yEOxh+t3uOnbbLede/pBA3IWDwrwk3tft6pUnJERZ2V9v
	SHwyJvYALN8GP9Vxhq8JNmrholKQP0YjBcPpzgzesa+MUpsitfDlqPDjyrQxNBihg0JfzvRbIpM
	nuWurzWBQskY4n6Aezdr+T9GNGST2XlZVYhl89XhEEvZlJyGGRVbn03Q+KNGXZMSem27EBJQrMK
	olvHD5hTrVTEHxJ4WJNjwU+NC3jkW3utFCTfR0RtRg1hryjGQSKe79SlK+yBvU7cDET/295hxLs
	JAIeIeDP0MZ8DAkXAGDmG+yOfVHIF2iQo8mHhDvM4roDerjqGBmSGgR5P/JNXP3IZtdDcOUDZbx
	14XNMeG+M//rp3SbUPf0bYdjvl0FcC5l+ArxlsGsxJjrXiHDnP/X8mBLF4Ae5fOe/kK53kCCePW
	zMoaptPwqrx73hwtmgKJzDDQ4zTwr2Y5b90f5XbsesY3Nlbq68u/BvIJCvK23En40QhDRDeLFib
	L951P8Ufz4yu6q7HWly0lT7irYVp1cGYyJY3w5aWavjqlr7QyasLwKF/XUTnFkE47OU4QfwyEZu
	X0bwFG9jKKA1O/lxJrnDm3q6KCMuPtyO+FF1nt7qYR+wxsQiIYRa7F9AN86r7N/dpVS15AeLO
X-Received: by 2002:a05:600c:3b1d:b0:4bb:6991:2330 with SMTP id 5b1f17b1804b1-4bb8881a890mr622690555e9.22.1795949273714;
        Sun, 29 Nov 2026 02:47:53 -0800 (PST)
Received: from DESKTOP-0KSTGNI.localdomain ([156.213.214.110])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm941716655e9.10.2026.11.29.02.47.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 02:47:53 -0800 (PST)
From: Temitope obabi <obabitemitope765@gmail.com>
To: thierry.reding@kernel.org,
	mperttunen@nvidia.com
Cc: airlied@gmail.com,
	simona@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rostedt@goodmis.org,
	obabitemitope765@gmail.com
Subject: Re: [PATCH] gpu: host1x: Remove unused host1x_channel_release tracepoint
Date: Sun, 29 Nov 2026 12:46:42 +0200
Message-ID: <20261129104642.611-1-obabitemitope765@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261114162006.3673-1-obabitemitope765@gmail.com>
References: <20261114162006.3673-1-obabitemitope765@gmail.com>
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

A gentle ping on this patch. It removes the host1x_channel_release
tracepoint, which has no callers. Please let me know if you would like
any changes.

Thanks.
