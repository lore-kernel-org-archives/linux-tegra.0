Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796194096;
	b=5A5HLvIYyNA+iy4xC1y9A6ZJcUyDfWBHjLcRetyND6fbEcPcBGWPKdBzSRl6YmVEabEg
	 KrFTWsLU5b3apQARxsjugm5zXGig2AJ26PiSKTnh3sQekK4yYzHztEt7pya6yiKW4D9/z
	 Y4xjrLgqOtIw/+1gl2BNMolp1OaIRiGYaZIHuQFOqKmWL94dISrw0QTThWfWFheXKh7hO
	 YDrwhtZrGHJEp7ulfprwVh7SlCvWd/WHzDGWXmdRa1zF4m/0xa/ow9NB2EW4y+X3g15AF
	 gbDsMTFwg5dIho4KHDw3vYaVPb91lRP3bLgv7SepYtVYN/Isn7xmsDscxTLOLcQtcJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=yDx5kH5j9qhEFwfa/gi5n5ctU2q0r8PFjHtH+4Xk8wM=;
	b=febHTfvDqWa4gAKLhQOwdMMTsI33AGvOjqnbgGe09G9p1HTuppJgZ78804dy4wU7QwDm
	 gHvU1TnqgaDN6kPMLBQlLFzN97/TtmykZEtFh/dWey1fzWDPivFQV7A13RLeYeltOmnAo
	 NJDRUWtjQXKfc0wxRfScFal2iC9cT8fEZg1+9Iyob2ZhHFcjXDzT3rmZ8fMmedI3yQkFC
	 O9qQ3wJYbB1POiMk0wMzKsaD1Z+x/tKbnsyWs+6Z/9ZSrKW6u4pf2Ur4cfSstInL/vJ4j
	 i9yRPJd/25YaVt1OxWq4vO7wB1cnZ5p1pOhEaIXgO+nxBJRX/Caq7pXVqbtWDT0wk/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M0izbA9X;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A749606A32C
	for <linux-tegra@vger.kernel.org>; Wed,  2 Dec 2026 06:48:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A749606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M0izbA9X
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f0621eec70so91380285ad.2
        for <linux-tegra@vger.kernel.org>; Tue, 01 Dec 2026 22:48:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796194095; x=1796798895; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yDx5kH5j9qhEFwfa/gi5n5ctU2q0r8PFjHtH+4Xk8wM=;
        b=M0izbA9XN2aKlNoxtgOTVIVRUHO8k6hbJPkAulOUG1urEyLdlY2r6opRi1k8MzS/bZ
         90vzJ+YWCw/LeZvV8Cvvb/xT4iNxRkwXkToEReUhJNXgNUp9uoBI2ugOCP5mag5WrXXB
         iFvb7zwE0c9ZX+/pHMSfEPyvN6vaUCc1YJ4UBysbnGz1cQnidj0mthhUY4h8cQgYos9v
         U7xQe2dPOOdNiNDNIQxLeSE+W0bXfuZ8rpkGZPi4EJwJC8KnVAcBBhQr4H28D8JWY+NH
         8W2j9HF68t9PQNW4TEe3g2/mLg0i91koPNeLGjpLgAxvavuv4QggXEQP/3vgQyJUuXPq
         rWHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796194095; x=1796798895;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yDx5kH5j9qhEFwfa/gi5n5ctU2q0r8PFjHtH+4Xk8wM=;
        b=Kms44jteZaUlb+eJeC1c0BuCoYT5o75TnGjL1U1uNY5rLOUIlbxmSE3pseL16dZlLl
         fsnASCpsz9sg/u8s0t/gqBM4ShiE5dX6qoHjlFWh+IJjCtJqASvBI0xOUIEEdlDkernc
         zNMz/Bl27Dqm8f3ywd0jLu47DSogX9g+zJcjKZBWldUl/D4Hgm+WEEMzJXjQNlxIKiDP
         tLLS2Y1F9RhHbJ53AY02jat5LYT/EKOySBIgc+dBJDqIN/1jjNtX2AD6jNAqEzgc8hgP
         Co2cmGUljyJV0dEKV63kL9mfv8qhCZZ/6amlBArl6pxj+KJ7ZwRGaxY7tVfnWjXTHKb/
         CmUw==
X-Forwarded-Encrypted: i=1; AL+hErGcm60RtsUVQCs2FrctB09zFECdoZAju10s/yPNSsbbLW9QKxDBpMoFrjJHBSQciX4DJlBXDXRazuSLlA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9j0hTWXUjfcrgrnFMB+sY1cndVVT3KWdyKrx9FHjI+3+azautS
	x0aYjCttmF6fmAdJJnkUPaDkqRocgfF+hlzE19MDhx5Tj81OvKlTTylW
X-Gm-Gg: AZFdTZfsCfvbsq73CrCSZtC2LsGZt3zY/GZXlYsnVYTMl/wxa+kFqX/RDt7n8Sf6fNg
	ZgOv2jTTTcUgvThHoI167FAime2fcWyy3ncTjXzJ6IoWWqdgNvCrWMNSjDw/8K8rxEIiiVR5enQ
	CEeY/P+P6owBIVSOkrG8E5DdUZztE9kGLPZo6BpFinhTmeYetQlAaZau6vb5V7yjY+Lx4CgYqkD
	EzFvu4t7yk2Y94lYKWH2ErUyvnDSy2S6flv3x03zpp7ePcl9fAbuHIvX6l4fsTibuVFFzTytBw0
	zp2o2HoHolMTfJhglrDk0kjQoVC/IIrw+NRHgzgUfICNn3S0zF7qSFJvxfJP315qdE3mwbOyh7f
	bDLmRIIAn2gcun7Ugtj54eS2Z1teQmrabNbnohYfUImuYj95BKdk4dL94cGLtqMegBUztpHPdRO
	LpgQJiGCAWiaFRsU5y65ajPAnz8fh/qKGDJ3oRTgzxrLCIr7b6AYInoNv19zReDokkcvknWMeHf
	UFb+j8nhwZESi9BpK9F7MlOhpapgPyuo2zp6A2243VmnEx47IvRcsmDSuesMwKKz6zHisYn5we0
	Mbjm05RltP2MNhsvybIOcg==
X-Received: by 2002:a17:902:ec81:b0:2f0:44b2:648a with SMTP id d9443c01a7336-2f161981dcemr59540625ad.42.1796194095373;
        Tue, 01 Dec 2026 22:48:15 -0800 (PST)
Received: from rigel ([203.206.255.89])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c42a6sm197624585ad.23.2026.12.01.22.48.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:48:14 -0800 (PST)
Date: Wed, 2 Dec 2026 14:48:01 +0800
From: Kent Gibson <warthog618@gmail.com>
To: Eli Gavril <eli.gavril@gmail.com>
Cc: Dipen Patel <dipenp@nvidia.com>, Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, timestamp@lists.linux.dev,
	linux-gpio@vger.kernel.org, linux-tegra@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-api@vger.kernel.org
Subject: Re: [PATCH 0/3] hte, gpio: HTE timestamps in CLOCK_REALTIME on
 NVIDIA Tegra
Message-ID: <20261202064801.GA25224@rigel>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130142435.1292201-1-eli.gavril@gmail.com>

On Mon, Nov 30, 2026 at 04:24:32PM +0200, Eli Gavril wrote:
> HTE supports the NVIDIA Tegra Generic Timestamping Engine (GTE), but
> only in the GTE's own counter time, not in CLOCK_REALTIME, so it cannot
> be used as is to timestamp a GNSS PPS. NVIDIA instead uses its
> out-of-tree nvpps driver [1], which reads the GTE through HTE but
> reports through its own character device rather than the GPIO API. This
> series adds CLOCK_REALTIME timestamps to HTE and the GPIO API.
> 
> Patch 1 adds a CLOCK_REALTIME-correlated time to struct hte_ts_data,
> patch 2 fills it in the Tegra194 GTE driver, and patch 3 returns it when
> user space requests HTE and REALTIME together, which is rejected today.
> If a separate flag is preferred over combining the two, I can change it.
> 

Using a combination of the two flags seems appropriate.  A separate flag
would be more confusing.

A couple of nits:

I would prefer if the HTE consumer (gpiolib-cdev here) could confirm that
the HTE provider supports realtime so a request would return EOPNOTSUPP
if not, rather than using time 0 in edge events for that purpose.

Similarly, it would be preferable for the HTE provider to only populate
realtime_ns when requested by the consumer, so as not to waste time for
consumers that do not require it.

Both of those could be achieved by adding a capability request mechanism
to the HTE API.

Cheers,
Kent.
