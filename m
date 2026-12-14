Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214649;
	b=fSQLUn1mndaIzAcEUEbp827CiwBqC4kgFn4Ns+/YezP3pm17gV6nIe/s59RmFNw+zO4I
	 IZlG6ZDTsXZo9DHycLuxSmvd/HxkfjwegiLvf8L3FUYOPlfcekRAEGKBkms17UdpDXHEo
	 OOQXVhetcC0YjFLkxha0cKhqE4ZuNVzXkBBTd1LTXDv9Md5cxv17Cur2T5fmtjSAzO8Si
	 yrVdhC36XnuYwihRN9tX3G1Q1IGrrA0s19zLKhYRkjD8a9F87ho1O6hxVZwK1eNkTFcIP
	 IsQ36THKTX6y+qXpP/4WLNH54Si4ES3cOrO1uJow0+TBSec4SODstoOGBEtoQV+Al/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=DHKnopgjZEXGfIIhGhFtiuL/uK0k6guJz2+3ENCt4kk=;
	b=nu2RMcE6LHcozUSaq69j0OIoX7YqjLsTLlevnBUg65Gj1CnGBmCd8nDv7mGHieQRhH98
	 C0zvZ4PKYD9CdG8D7K+8YuESV2GslpxFxYfslwI+vXJjaREpo8BLfqnBz2P8GldFHkJHo
	 ChdDpKPF/GAANRXweuUZjGAnQQMxb5tx90etuZdfmbnMXKPzzU8tyEPr0Cc/qPhCNVHCF
	 DT2VMXW4wN3QSxZoZeyBPIBnSOSZn9MAruaXgJjAFctNNIm3NGbphILbz/APLbtNWqkrq
	 463NMPI7yZn8GhxvsQ7/RR5ks7/Ta9XxJopQBWByncqhV+nS0pa9KseZb8h7NdziHRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wgzYoLsK;
	arc=none smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBC6C606A69E
	for <linux-tegra@vger.kernel.org>; Mon, 14 Dec 2026 02:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBC6C606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wgzYoLsK
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-4af173320f9so1677186b6e.2
        for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 18:17:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214648; x=1797819448; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DHKnopgjZEXGfIIhGhFtiuL/uK0k6guJz2+3ENCt4kk=;
        b=wgzYoLsKMU5svQKz+he87yB/uZ5vTVaP3Fngv4wGRUM10g2cUIpPs9yS0j3XeljrzF
         hmq+PxJGkRLrHLP9m+Fs6bAs3wgd/EI1JldNtcORZaZWP3VUf28lGv7Z061CLhzuN0Jy
         AmoS5U650nmADpiZjyGmbjon91QWVbDZfxtNdmgqar1GmPsxYqnxvS3oI/fnm0iq9ioJ
         WaR5xXf+B1p8m2LCXKV/mMYj8AkvJ3e4wBHgON03LlXx9wqm0JduUW4EQYUVQ6znAALD
         urWCRoSV+WFuCDnqSvxeklmz8PnwpSNYbwci5okoA7nowgrul7C2fOZpecIdH1mx0RVW
         Ou8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214648; x=1797819448;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DHKnopgjZEXGfIIhGhFtiuL/uK0k6guJz2+3ENCt4kk=;
        b=b60C4Q1vLOG/7di00YA+DQ5J1Dg1l/UIrqqo78t1oTyR1RW0iGJGaZuC24NleK0G+S
         UxwWN0IKzQi70tcdGQClLV2ciRE8yGj8GmQKwR9EweJrpuOFZXTG4/HbQPmiu2YuWNaX
         VXbPUMPcX8XnXZsx02rllzyah0/J5RXYZiqpfu+uL26PeaF/5P+Y3IN0+ohq+NZ3V1RL
         uW9+lxXS9bETp3NrPZ7LIerEnOcjnnIQEsj1X6wsyFDdJ5gJFw9SiT5dOv0SqH/J8Htl
         e0wkzHNveiaiFUDucLp6NdIl5rVvalsq3WrP/zY6BbsRQrW8DVpDQ6w72Jr1Ufd4TsfN
         qFqw==
X-Forwarded-Encrypted: i=1; AL+hErG9vhJvLSA69yqsec8smYDslooE6VXfltRVFzdlfd5fwKeJJ94kVyy+Kk+P8U3w7QO6IpvbFg1bva9RWg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/QbuShYlzAq1pR0wS4vEOIuu9kTvY3/y+0jpC3Ie4UBLbhAxu5
	inmdGhEq+PN0As6OOPlqSHTVcoT3HznTEZcq/S9UDh6NcQwM05JevxOJ
X-Gm-Gg: AZFdTZdhr5AJs/oyFv1+DYQl7ucyYIMZGjFZk9f2wu+TEzFOI2NAOmSVsa8D3Yc0aOi
	i8RxMn1qBQyLUBbTmJLO8yHLa49vGQ9AIhukRMvHh3re6zRUHg+voAbATAc2JhXYrnqxQbb0bMh
	ll2sfHDBY+9mqd2r+6HrQHGZlHdT0ohyJ1XqwbqrEyOdxzRQ9yVrG7nnSlGIeQm+oLhn4nDLy7Y
	hvd2uiksFc7gREXOcT3OUBIdgPVZ0+CTXqfBDmYaHdSPDutMdJoNSsoeHc/yb+ManeQNlKmT4KA
	nijWYlCG94slCBdkuMJSU/7aWq+XLpDspXTZJZn+zy1ae2jQ5aU3UHAk2UZ8T5mJ5osGxF3Wvtb
	cwaHvLS6NFUBj4S3EDiKkRKmXAqxAeuwYKpQRojL8CKtzhik/doDESLXSkf4Sdf2DTGe6P1OWxv
	Wt8HXUAc0sGvdcf+nmRnsZ7SbOiyWsBo/QKAeQ5MyYVZSeaTv7xdk5LxF4C0MGmTXamtYeKMfTL
	rlTRgZ/ABZAcOlqekDGoSU+29ifv1SOAUOrV020HmgoXpGCZYVw7hg2X+QYDrShS47xHrSFyA+b
	1ic+w7GRh/WjEsRxbd2zPICSNCYGN3IWXHjcjxhmnsT+Vjrf29D/NSAcMPWGTu9PUOSmtsDD4S5
	7kOjQJ1X3l5m9EF4zJte+xZj4FtdXFSQt21E+aNYRdRrVwj7d+zBF6/oUhWtrKqPcDSlmva1FTi
	Cv4d/AreST1ALeLmCxZkMR9cwoRGmsaYOJp00BfCZj8Hl0Ftt/gqdeAJAD4cR+7cX9hz8sIn3/b
	05mPBhfbhGUxe5a+pBjIpUt
X-Received: by 2002:a05:6808:6904:b0:567:e716:dd53 with SMTP id 5614622812f47-57fedc8257cmr6296789b6e.46.1797214647826;
        Sun, 13 Dec 2026 18:17:27 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:27 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:00 -0700
Subject: [PATCH v3 01/19] clk: tegra: do not stop clock change completion
 notifications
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
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-1-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Prashant Gaikwad <pgaikwad@nvidia.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Ulf Hansson <ulfh@kernel.org>, 
 Dmitry Osipenko <digetx@gmail.com>, linux-tegra@vger.kernel.org
X-Mailer: b4 0.17-dev

If setting the power domain performance state fails after a clock
change is committed or aborted, later notifiers on the same clock
can miss their completion event. In particular, a consumer that
prepared for a rate increase can be left waiting for its abort.

Only PRE_RATE_CHANGE can veto a change. Keep returning the OPP error
there. Report a failed POST or ABORT update on the clock device and
let the notifier chain continue.

Fixes: b1bc04a2ac5b ("clk: tegra: Support runtime PM and power domain")
Cc: Prashant Gaikwad <pgaikwad@nvidia.com>
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Ulf Hansson <ulfh@kernel.org>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: linux-tegra@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clk/tegra/clk-device.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/tegra/clk-device.c b/drivers/clk/tegra/clk-device.c
index 0183b1547f13..cef0361aaedd 100644
--- a/drivers/clk/tegra/clk-device.c
+++ b/drivers/clk/tegra/clk-device.c
@@ -88,7 +88,15 @@ static int tegra_clock_change_notify(struct notifier_block *nb,
 	}
 	mutex_unlock(&clk_dev->lock);
 
-	return notifier_from_errno(err);
+	if (msg == PRE_RATE_CHANGE)
+		return notifier_from_errno(err);
+
+	if (err)
+		dev_err_ratelimited(clk_dev->dev,
+				    "failed to set performance state after clock change: %d\n",
+				    err);
+
+	return NOTIFY_OK;
 }
 
 static int tegra_clock_sync_pd_state(struct tegra_clk_device *clk_dev)

-- 
2.53.0

