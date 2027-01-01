Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790165;
	b=VLOHRZXHRTiHail5g6m+tD6WiVzEjJ4dbQnJi7QQp7lFJroLC80DrtHpGQ6KeHehklHb
	 eI3eaDn8oHqGPl8A4zJp6qKMja5cXQanJPICsojJh1Ter4ItqgtVMREKrp9KheWOqEwni
	 oR/3S7L600fxPc7a9sm5VHKeBUKfE+eZ0hhSmQ30oKBx1Oe8BieHoPx7Z0j5nurDNGXl3
	 TExscJIEntN967R/KQ47VTDwb5BYT4dyAJqVzZ07QUntF54tEqjq+z8KIJbUmk9KhvnDh
	 IU8sV+zKGLhFXe7Wb0d/NWC9jqnWf6RErYdG+2H14bFvFUCTsugS1UwZGP+YlZCW4fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=o7M3eKjswiieHz188pFiZ4LiTpwWUkgNYXPQNPF0dK4=;
	b=KTfJqk1G8yWAyO3bkWoEPJVEcyI1+5Ft4wklCfYr8TpSWks7Iz4VO28RgkiE2btjOJx0
	 94+J+m7kWge8C4ejGNYeUpJxu2N/3+BOga2FAewJw/bhzV+8PPRpZLVDQgONNsYTWaBL1
	 ly/RxPc2TJf6NuiKgd670zUyD5oS8mZf1e+y6t3Q6bb6l2xoKrlmZ+qAmFcX7rZj9AIu+
	 PCr+IrNcVgeMRTAfPQ3YIMfSpoU3lDHwzoGvl8wiU04/GXnpE33GNj4u2/i73Rp0gsCeG
	 ByKtkgVyWcS/CVzbH6OSeIBK9uNjrLhRtCL72py7roPwGbrWmohAaGiWTwv1pkz0OeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PadfMsP2;
	arc=none smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EE67606A31F
	for <linux-tegra@vger.kernel.org>; Fri,  1 Jan 2027 07:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EE67606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PadfMsP2
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3c3506ec257so59899191fa.2
        for <linux-tegra@vger.kernel.org>; Thu, 31 Dec 2026 23:56:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790164; x=1799394964; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o7M3eKjswiieHz188pFiZ4LiTpwWUkgNYXPQNPF0dK4=;
        b=PadfMsP2ReMTvS5a/HD0sD5VcK6HIfd+NFJ4ePEXUl2uWTsai2AMidAR3VcRN+V9W5
         skekhlYLxU3EwUoixn82cIarvvku2gwkL3uYkGavJYsOiDCppi7N/8OvD39fmnzKht7a
         T8gyOgvahtKm4+GaDGaYIqwEFq+zf2LUoEPaBOp8gG6gwAA3+VYiMKb/ngeamQT9k/VB
         Aq43WWjeI7wbUh+wFWufh53XCaYSpqalePsRFodHDcQZByJ/wl+bcOq6w+mPbLgTw1Fc
         uISLmd7phauddFQTMiirsDwn2DMsJVu5jKP+uAaJ7fqAqNTb0/FEXYF2U08D5c+IfmU4
         w7JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790164; x=1799394964;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o7M3eKjswiieHz188pFiZ4LiTpwWUkgNYXPQNPF0dK4=;
        b=wEAGmvO6N1okle3qFDOHjvabiuRMD+ZVoK1DT73ozTol7ruHGmWqQDNdOq8AhudmsJ
         6bvuvSSsepB9LB2u1m1WwwX8c+rYwkQZRfwSNUGbhXldQF9YLSgrnLy/lhmOlIurfGx4
         EqEsHxfyex1UqG34D5L5srkgqHnhZ4y8FMQLuChaD9+xDakiYIOelW+QSNiPXnzFD0rQ
         sLebIVqQbJTSSzXp4BYNKBrVogY19mlykrX4DpsJ6VRrQPVPdh+Aq9nxMJNmoZrjHa8y
         taTL9RMT+Dxb3Xd+sPyhmfuGydzVv172a7aalZUDmofVE3cNPW93wkS7BHuFW/JXe2g/
         2jXA==
X-Forwarded-Encrypted: i=1; AL+hErG8qjABIefZi8721qlRmUICUWNhFrWDigsJgoVbhT0YPvPnANwin15xYuzO4PmCuNdBYlDlHogUftyyyQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHLUK9hRf/RWxTTaBkaR1XUnIFWjbWc5ZurPyiEzLLOkOsr8I4a
	J1iEPXrY2m/qu2zR56DfU9xnVuJZHHd4f3Yxnv6hRuu1z/f62gPB/rY5
X-Gm-Gg: AZFdTZekK0jA6vgdazt/hJASTYgFVVx0dUQXqMsuIg9TBZhlFDPZnDETDz2K4r0QNYT
	aR+QPXiI3IZy0zrjAyys0M91w/ND6JrZPtrSjZdewUGtIJVejfCeWaJsPeIh1R7/Zsj3SJCggcE
	OAkQ6vCnWbHe0dbd/qFb2cbAtsQjsArNM3ZSVl4cfaiz5AjOHlQX5mcI37XYomv1Q9gRexT4orM
	jPXz974eAotdV8Xcv8RXYUoegLmvOXZF5yVfRid5sB5SJe1Byyih5dbmSFz/vs0MiAOU1vOgqiO
	iPCD1T29Rbvwz/0rRa90Upb+60oquOfsXQ82McgHgclMVEpCtnyCrVlgAb1yYd857fs4YbOZR0+
	5KlIn42N7/44Wrel0WPJV2BKCC8gaSXrIkzo4puxaLxCxvglqXcKCiNO19ZaZ8ctlhcVfJbTXBB
	gz/EdYDdeloKutF2A2ov0CCz4cqg5GKtQvMFJzfgCzjZYYL3mEdW2q2TnwDDq2rlpyD1yoaraQm
	GLfQ4kLiQP88WHNDYQSD5qDuM8ojiazqleEzmyJ7fyDSIF8LjiXMx+tehE7gVuYqst0MwzHQj+h
	Pa7NQvL84sWFY2P/W7zF6gm8A8YLi/p96ARixfBL7ILLEpxctC8=
X-Received: by 2002:a2e:be09:0:b0:3c0:d19e:a12a with SMTP id 38308e7fff4ca-3c25452558fmr70157801fa.19.1798790163548;
        Thu, 31 Dec 2026 23:56:03 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.56.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:56:03 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Thierry Reding <thierry.reding@kernel.org>,
	Mikko Perttunen <mperttunen@nvidia.com>
Cc: Jonathan Hunter <jonathanh@nvidia.com>,
	dri-devel@lists.freedesktop.org,
	linux-tegra@vger.kernel.org
Subject: [PATCH 0/2] drm/tegra: dpaux: handle probe failures
Date: Fri,  1 Jan 2027 11:45:53 +0400
Message-Id: <20270101074555.132-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These patches address two tegra_dpaux_probe() failures. Patch 1 publishes
the DPAUX entry only after AUX bus population succeeds. Patch 2 returns
a runtime-resume error without leaking a PM reference.

AI helped review and draft the changes. QEMU/KUnit checked AUX lookup
visibility and an injected resume failure; no Tegra board or concurrent
probe was tested.
---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7

