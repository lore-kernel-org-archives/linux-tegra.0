Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383548;
	b=kflAa3fcGZ+i26WREbqOmF4oAQgDBxQrrV10tlAsldsqKAKIM0Vpr7LDh6U0cmQm5+Sm
	 AMCPak3M4usJKSzl9eEA34QcvywdT7y1T30gknCZfBnXFw+/QNd0Mg31+KNSDv0hbA6Jk
	 w5fn4x7iTWs7ReaNvNHy2T8xjETPBGFVHi41FDZdRGHvd2R8FYPbGlas3G38U/sp2/yst
	 zpAx3fu+ly6cgQNTss39aL4iEdrmYKvxlYWRG1lh+wZODj4SUazaGZJ6+/VORRTzQV+bf
	 DAchSu16cj1ArMUdX4AuMqWhgMH7WfvJn7FXzG5Ep2s5tUDwHJi2XAQ4FnCYmcqXmpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=DHKnopgjZEXGfIIhGhFtiuL/uK0k6guJz2+3ENCt4kk=;
	b=Bz2/Alh426uT177T4l7BwDCRduvGrTCBItLFrvwZb0kU0cuFSaDZIWcvppEKS3p7D1t6
	 U3P6wowdQvG5EHWIsGf5LuLdJGp64YE9+VLojM4a5kgCOHmgw2IcfVUMwXr8OC5OWu8ny
	 WNjWM3Yh4QVlCif3uDBUPNVIS4dxjhUBdZV60o/xNF/JgIU+wWMKyeQTVPMsnozyqyv+K
	 gEf2kAzgDT29gBVdZ7XFjyWWDo5Ms9ak7Sl1ygExHRZFTtmRZIHb4AmP6F3xcKZyaW7Cz
	 2r3OwzlBkuJzF5f9/+hYMMi6EKr9p/x91R4Z+JVYMLW52MoMvKjJvUfSGijpDnqnvEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cpqoNdAy;
	arc=none smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48637606A334
	for <linux-tegra@vger.kernel.org>; Wed, 16 Dec 2026 01:12:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48637606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cpqoNdAy
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-57ed77076aaso627305b6e.1
        for <linux-tegra@vger.kernel.org>; Tue, 15 Dec 2026 17:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383547; x=1797988347; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DHKnopgjZEXGfIIhGhFtiuL/uK0k6guJz2+3ENCt4kk=;
        b=cpqoNdAyH57GdZ93/1ZUQnzB8PoJcLHfhmMvUHAhJ+gaaWERhi31SQgviypL/Mv33S
         oiAb/yHcL1gxUiZ8QE1Q4go3A3rBeopNoQUR+4/81w0Y+qpKEcwn/uuu6ETc86pCURns
         cbgH1g/qtNQQv0bYPRJIQCOCVMUPXmpXXrC9MrVbNgilbOCf0fjJg+jlkweDLMNkQg8w
         GFijZg/1y2OAAGwGijwAzWOUIDxbXaTwt0wKzHQDiB4MNoT3JUuN5Ov8G/FPAgfTZHON
         o9IguwKcq5Juu65PU1ubM4dBfTEgTutnIPsvOcDYgB0CoTsBjgr2zrsj5GjG0xA31F9Y
         NIuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383547; x=1797988347;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DHKnopgjZEXGfIIhGhFtiuL/uK0k6guJz2+3ENCt4kk=;
        b=zTO7hnI82bdMomIqgixKM8GpKZDSXkqEW/g9I6qfW95ZSFxuX0BDY0tgD5XhxnNvYf
         HOicET6KDkcNjhkfrRRzeMt8a9MZxbj6eWaAsfQyutaY+VI/EEcLSP4gplnBsW8+8v7X
         GzgF3gi6fVxwTnOkOk5mUkzqwieuzEpBP4RIcHo+c1vyvV8AnBCkX8njsOPWZoUjbzzb
         N2BarInwMNC0+vacVlOYOhczy/fTWtDVIENDqImRcbdbJxvNMLEsDCk+afkYcCeQ9pTJ
         CWuKTGKlAkLNfAt1U4fxrJAS4jGirtNGnaY44xD89u2S0lrceuMDojF/pV1dg9FE+8sH
         17+g==
X-Forwarded-Encrypted: i=1; AL+hErEiGNLycH7RKuaTZLhdezw9vM3fRfAjWf5oQbwjDcgjxXa3tG4BtRi5X7o3sLhGk9skz8UP4U9k1bfIYg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGpfR7VpYbuZr1kSPWrMSPdJPh6W1ylW1r4uknzcQYuAoGWREUs
	BE+0/cNpyf5njIn0XOJBflvsVaAL8ZZK1l1P2MUETSdU4O9xGvfODa+v
X-Gm-Gg: AZFdTZfYwq3Hx7OXZeRYrfhYGK3S7iEZrNEzlVGw1+X0xTa+EJ+x8jxOvRW5LRbd6yT
	YhL0AQesBnCgsYsKKWQPaC2PFWqoc7OVewEZnYjfbJO+kTedJUxDyqnsjURu0q6Fy7fsTCyTQCM
	kYHqdZHVBdbZzRI3cPxllf7AJ/NalZmaOL/kMn2kYHWPTVSxGThBC6tHyFbkZTAsYrFTkCfajoh
	gE/yY8rNi+8xBywxZ/cgSKJFJfhtzYQggB/nyGIUqa8rDhDm/+7NrE75XtmQZzBtkJKBEs2Ap72
	IRmBQoQpwskBfAAxnhGq4SJpbH1TJex7GdXhZFaTm2/jJTrogDg0Ns6H+YbA+q8YP0yO2JA9TJY
	joe4juxpcs7bGUeQoM42r39V9zqV5TXwuWkB8qCZ46tAvWo7x2D86J76Fj+DtN+ZxttPW6v/0KM
	2Xf8JOzJ5kfDVK91t+MN5E/c0JY+hAgFFt7n7mJXIRMUwntRMEiz6s1Ce4x9GuGC/hswX45EGI7
	HN7X9dMufHS3aAJT/QVR/HKBL+h7+aVErkboLcwqGkcXUjpYrSUOrYeMvFrtgZept1QzFU4v7Yj
	sVAEaBAmk7IY3HMu/Te7aqrdFuSQE9Q+FkhFxXdxZVJYLR0UlOnyYM/vV9RQGUMU5r73IU7BH0p
	nIXRawhGwpd0HErv1AjD0Q3GH3h5glYTmLUtbR8mnY3xxogC3vYwQtHYnBkAiLlGyGMBN567s/n
	Gcx5vPAk7cVg1NP0hCcfRanq/ielNZ+zjD8Z84t9Y7RjkFo/USyKGkrDyWtE7i/PA+vqVqH3T2n
	4I=
X-Received: by 2002:a05:6808:3c4a:b0:571:a186:d6b9 with SMTP id 5614622812f47-581e55fbd43mr1510695b6e.13.1797383547231;
        Tue, 15 Dec 2026 17:12:27 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:25 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:12 -0700
Subject: [PATCH v4 01/20] clk: tegra: do not stop clock change completion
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
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-1-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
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

