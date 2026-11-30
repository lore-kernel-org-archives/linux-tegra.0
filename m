Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048683;
	b=uqFOtJDwN4JkGfihyiQ9hgizd7Hm4TDgMKZQ/7xOO9N29e7Q+d/lfZ2hVw4l9QshGaj/
	 p/dDw/eGaD1URbvoXGBlG2l/QcsjXP9lRXClB6NNaToWIvUlrtdwag3OrzXdHW8m8ThFy
	 3NP2bigoduAwfWlwAj+E7YX5zRb0XxIRpxrYZvGdx99SNS3A2cJTeqN9JCCE8DK3+g2DJ
	 MIb+B/GPtdgAqeH5yW/G4dZVxTT9T0kS6nVEe1Igp95BM/F+7Bj1lSCMtLZ/DZb2ghIE3
	 7U7KTKZkOh8xJWPvgi7QVzzi8v8TOUFGP3sOch3rVaidy+BNGNb9XLPaf+AtIN0R5cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oGyI3mjCRJl4Ncgy66VcflEEZY1ngHdfWzboDiG0l+Y=;
	b=wBqH7U7ZBoLwvyiXz3C71zvExcb8TcI+bKLeMswyToy4pIhTrKMw50RHvYdoH8nztwKB
	 8/+K4WtqLoWSChLEoTLxgVSfALlsIHwRaQP4zWKuoTZ7uaUWozS0L/UNGsrVAjc5c4iSE
	 IBf5I/FrKC5vSBfgf7Zpx2q0zP+O28/w7LlR7MyCUmysdMTlj6+fR06fJIynLCXPXEsTC
	 TDWbB5nGHfK3t1lRI34VMskWb66WLbxWoNMGY5L7wygODWr7IbNPe6IbzQDiJxRrBrnJr
	 mHc0DlOwpzEGdufguvhp2qeH2O4HJCEtOCcE30g8DgMWFfOqRKRAbuVrNM5Zm/aoVEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VdvBQOy6;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A53B606A320
	for <linux-tegra@vger.kernel.org>; Mon, 30 Nov 2026 14:24:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A53B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VdvBQOy6
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so52398225e9.3
        for <linux-tegra@vger.kernel.org>; Mon, 30 Nov 2026 06:24:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796048681; x=1796653481; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oGyI3mjCRJl4Ncgy66VcflEEZY1ngHdfWzboDiG0l+Y=;
        b=VdvBQOy63H28IfT5exAQ+2E2fCQRPEWX0ZAtmldRFM6AadQwNqTKgA4YbkrhB8eVMa
         tLLCuBxDgI63LjPMalO34VPcN+gFV955Ij4nbjDp/GrvT5ISUe3EZK6iHt7obzufhof4
         90x2YE9J/vZiyvL8Tlmoetw4cl9RPah4/XqzuuNLliILGxeRJBLiTnp4FCBYroiqKzMF
         AezFBsaNXVJlxgY/AWCbK+ojO/YhFDSYxLy1canAooUqdJpRKuJ9P2PghcPQSWtpO/8C
         RJqZUgzwOmzDLXyFJBlSbMx+u8i/N0D29kFCp/EGzSz915mAQIOXm1VdmZkBxfwzk37o
         UPxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048681; x=1796653481;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oGyI3mjCRJl4Ncgy66VcflEEZY1ngHdfWzboDiG0l+Y=;
        b=RE7b68kecyi+FAcXMolJdmy8K5mpkvs+T6B0NLwy3HrZyyxDEFdE917GZ4+FHDzS9I
         Co7glordJYiZPN3bPvpvWSDwmbTgRwWj8dk3waDg22i/xdCcwe+Cx6sFgJcRmjYN0Tz5
         kpeGhKw81B8/UgQRbT3j2lXrSdp4chBseWjTUILQ7bTa8HjBLtlKVSR4KXV/Evij9hqB
         VkRWfPlLE8BWruUtuHxgyGaFRKaHQjFZ3GlO+B4dTw4D5SjndEkK43f5vpL0BqQl+BBI
         xCnuY0xv6jtDk+tc/52fIa2QX2PBpWr1Mf5nGhIReqo5gQzEm2sb3obaIM0UsTpMM5hy
         BAfA==
X-Forwarded-Encrypted: i=1; AL+hErHNYvlpSwY/oEbDxKxvvq8Cog8YS4ZQmWpv6pZkPgqQhjjAV5b6Zop1TiGOdSQSekw+x7My4yD3I1aQqQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8SMXLarb0uB5ocG/4VZ5kaFRigxhreELwqU9znw8AS7tCFG4UE
	R60d7Q6KWNyHUSmjE6Gg+mOwDxfW+OPhipt4PypudD4QkEfJlMTp3DF7
X-Gm-Gg: AZFdTZeVsbr+6wda42Q2UjsFkcTsjL9/Zd3/nXHxfJMGTvqRbsT8gDuFlITFtBjRHT7
	nGk+3dacCOYIZLrREQ0TLTTimIfXHDW4D5PXzyDYHnMacaCdNnMFfJggB6wN8l0q5ntlEuTZkCz
	ZjVyhhu/0bINi2b6UW935Lsg52gAfOsbAau2Qqq4uBC+8G7v7cgB3xlrc+I8g4OWFVW1HpEaPG8
	AN81+93epczSNGbJnLk87DqCd8xblhtXeUszh9WB98UmK4FJ4sEqKpH6v7ZCq3Ig65o/TQgwFM4
	IHKV6grgaTik+v7swFQ+DIFfN3DU3aiNr/J7zRGoBb3ERXAC09gZnZT8fPJGIV8e1wzM17wOsfc
	wTWOtQ4TnWUDO2X/q+8neNF4QQnk4I2Sby8+SvT6ziBWeDrS/ZPJeWf/jqSDyEfnYpY8zlPgrE6
	tJbzdSmnuKC9xf+bSTSxOnxbHIkiaGFDCmBPPgEheGkdxvbIul3G6BUDMob5HUtihQ4iSsEuvLx
	6M1lAUqRfnOELkV6nav5LrTDKWKC55EbxK7TdisdxVfpA/49wHdkoXKgz/X5JItymBGnfc/1t0A
	P1Vk+tDwpppVL6CJoe2LOiymySN2XmyrBr1m2QmYALJc3+ToOt82G0QRB1qCKqo=
X-Received: by 2002:a05:600c:5303:b0:4ba:495c:2f5d with SMTP id 5b1f17b1804b1-4bb8880767amr619024695e9.9.1796048681328;
        Mon, 30 Nov 2026 06:24:41 -0800 (PST)
Received: from localhost.localdomain ([104.28.180.169])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm62407055f8f.56.2026.11.30.06.24.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:24:41 -0800 (PST)
From: Eli Gavril <eli.gavril@gmail.com>
To: Dipen Patel <dipenp@nvidia.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: Kent Gibson <warthog618@gmail.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	timestamp@lists.linux.dev,
	linux-gpio@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-api@vger.kernel.org
Subject: [PATCH 1/3] hte: add CLOCK_REALTIME-correlated timestamp to hte_ts_data
Date: Mon, 30 Nov 2026 16:24:33 +0200
Message-ID: <20261130142435.1292201-2-eli.gavril@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130142435.1292201-1-eli.gavril@gmail.com>
References: <20261130142435.1292201-1-eli.gavril@gmail.com>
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

HTE providers report timestamps in their own counter's epoch, which
consumers cannot convert to wall-clock time. Add an optional
realtime_ns field for the timestamp correlated to CLOCK_REALTIME;
providers that cannot provide it leave it 0.

struct hte_ts_data is allocated and used only inside the kernel, so
the user-space ABI does not change.

Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 include/linux/hte.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/include/linux/hte.h b/include/linux/hte.h
index 8289055061ab..076ad0a4ba84 100644
--- a/include/linux/hte.h
+++ b/include/linux/hte.h
@@ -44,11 +44,14 @@ enum hte_return {
  * @seq: Sequence counter of the timestamps.
  * @raw_level: Level of the line at the timestamp if provider supports it,
  * -1 otherwise.
+ * @realtime_ns: Event time correlated to CLOCK_REALTIME in nanoseconds if the
+ * provider supports it, 0 otherwise.
  */
 struct hte_ts_data {
 	u64 tsc;
 	u64 seq;
 	int raw_level;
+	u64 realtime_ns;
 };
 
 /**
-- 
2.43.0

