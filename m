Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870176;
	b=bLHWVb2r0c9D7MzQbrvSeFC9zdoM96+DfV/TVhEAyAmxwFcCq1IIuJIMeGMl9XR5sRKb
	 dSUeW3kXL0/+0gJHa9Tya1YtYO1w13T8pm0reJe8gizUwY5fk0qBqxws5LuqkxmYFzjAA
	 2M53ez/MZsFTXA7LMlOsmB5g0b2Vuj/w16FxshPnH4fucVqa0wkseB44w//wjPismJ/5d
	 e25BUfZ4hR97xew2AFJ8XxdY5c1KJhmNl92yEVw6mgh0ROkCuML3YxqNO88zx1eRuWj5h
	 MIN1I2iTO7E6YFohiiockSRfnVzluhK5WcLwTBKBE/+KJdEq5Nrxsc2E2P9p1mmE0yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WGAQuL3htxrM9SzoplSuecTRQP5j0aR5X95QUgRxbeU=;
	b=IqjazsebyLGymWLrVAw32N1tKfWanY4BofOwiL9Rftp/vEqbQzoC0ZYZfuXYxMiDYJbt
	 Gx6LH5p5mOYNwPMZASkKqNPhRX8f9w2CiVdgOzBr+Ryg18bZVlSbGSYP0RLMnOkxlFd8z
	 AN+wEiPEv10oQpvmB9y4pIjC3EeOxpHxtWQAIH3qfEynxjod61MPQblVcMMHtzxCuC59v
	 mwpnm/15BjE5WWg2yWyeVpN+kTXJy+qC+upHBYD3AAV6bEZmqXskp8s666I7ADMRDJCXb
	 /3miZiuW2YEmfyUz6Q4i2Bs2gmMbDeriSR6lNJ/5k7DEJOV4CAk0YhySVtO9vMPsfrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ou/IBcUf";
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68FA5606A338
	for <linux-tegra@vger.kernel.org>; Mon, 21 Dec 2026 16:22:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68FA5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ou/IBcUf
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-5606ff21b94so23030461cf.0
        for <linux-tegra@vger.kernel.org>; Mon, 21 Dec 2026 08:22:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797870175; x=1798474975; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WGAQuL3htxrM9SzoplSuecTRQP5j0aR5X95QUgRxbeU=;
        b=Ou/IBcUfd5etsd2p+XSWf48/ltrx5ocXxujYL5vlUQXXRH5t+nYDjVFts42E9zGL6x
         OyC8fuYYnAcRTqey+r9eN6nHqohwO/STfskPDAzISNv4+caAJOM97ahud8sj2lUXupSs
         m8ilp7YRi6XQLhwOShSLDiHxy05/4hoZmbFNI095EOuoIU/XmxZb+6LqZNFuw4+H0nZN
         wdWt0de1q7fo/gS48GYChV650tTASzOM0al6IT8MWVNGo6lMXODA/hEsXjJQ8gpWyqlD
         spDYRYPlTA/R5KTBcmowvNqDmGlMcNxtzQOlX7mYYjMiT8yDrnmrxYqNoJYptUkkJoeW
         6zkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797870175; x=1798474975;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WGAQuL3htxrM9SzoplSuecTRQP5j0aR5X95QUgRxbeU=;
        b=oh8CqmoK8PpeI3HBiXTklJREMYZ4f72VrTh2vLhuvGSIiylZOCNohnQjHDxRsn26z3
         kQyES/cbHdoZDuh9lKHG8pVuwb6jSFT/Rwg8SsRnrfwrrEeWR2k8fuV+w5VBJkk28Ssq
         S7ekv+ZiL2+0tsWm4X+5/DlVFzwLbctRIk+UotlZamY3F2X7zp+HV0jXyZW7nk0shgcR
         bCKJMgJD35zWkszKL4y5oztdWWjTsv933EO2Y7GiODTYgBcgf8vItoN0fY5d9AHRY7wP
         uHH++XL+6M2pqbPqu70PDJNTXvx00DNa37WEioVMbrjEhYPaU6VdEHevdxiB0mZZ4+/p
         U0Kg==
X-Forwarded-Encrypted: i=1; AL+hErGadsqOUot2lIEW985xlRoBKREMuWT4BCW49Eu0pxIM4n4gm6dnd75o5/zRGKZjaJxpm9nTw8kEFNlQsg==@vger.kernel.org
X-Gm-Message-State: AB4q+uG0Azi+L7LOMQ9u+DmLw/3uhZEcj2WBalhkAyxcI0BDM9/jksR/
	AORZDggJrWdreX7kaAgISSigYYJ3VST/TQwpwYuAFEUEaObAeMxS7foK
X-Gm-Gg: AZFdTZfi4Mgol58oWH2Gs0VWvz4OMarKt3bmiFDlGJmy8c8NG2k4cCKlueP6b0lqCJO
	9E6lyIS8ZKCFFkDS/JNNvfSBp2J9X15aQmkBYGm7EzKvf7W4v4nPizPODdeE2eQaV46o0ezV8LZ
	F0rY3N4wASNb1cX760BLzFdFncHVaBQNZOh3qJefom5cULNHU2aWG5I/8lo1HNJHtiUKWNeSmOq
	Qpy1Zs+eekSTvqoaffMZniSKmBJ+sKlElCRxtvDTu4a3g5hnIckqzvzkdKsLfs7rTnZtvCpVbdK
	RghIHXdkw0JN89OpfkZqsIOD9rA5nH1R+vndCoN8GBlnbbiy6qAKflyJV0oVysUEYHKhek/8CtU
	7Fk06ZptQCRdeUS9pMN+A8PRJcZYJ+j3im7QmBB7MQKFFpAPzI+I3o5RO//utiwiHAXCM40muGV
	XQBoGSFGLCjNHtNchm3nmhiMwQvydIpsHYtANr2/EWJK1t7Vvzsuj2V6NzHI0B8GCsLKKwS2sYC
	pfNZMMWs6QDDYgfUAtGFnJhhr7AnhSTy3BqfHEPaYDVzSCz98SXvyum5Y4LyhtGfwODF8lSFREX
	/L3GvNFS3NokUzcT++Xy4bndRQWUOiH53sAdI8bcjH48Mz1UZsoZBk2l0sy+FlAL9VUozGn+6L5
	Kaqh7NXpg7KsT+JQQt2stjfMvje/zmA==
X-Received: by 2002:a05:622a:7a13:b0:560:247e:af62 with SMTP id d75a77b69052e-5606c4ad2f4mr105268011cf.74.1797870175350;
        Mon, 21 Dec 2026 08:22:55 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a68591fsm68192801cf.27.2026.12.21.08.22.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:22:55 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Dmitry Osipenko <digetx@gmail.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>
Cc: linux-media@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] media: tegra-vde: Fix m2m device use-after-free on unbind
Date: Mon, 21 Dec 2026 16:22:50 +0000
Message-ID: <20261221162252.10242-1-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221012253.23359-1-gyf161023@gmail.com>
References: <20261221012253.23359-1-gyf161023@gmail.com>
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

Please do not apply this patch. I submitted it without sufficient testing.

Sorry for the noise.
