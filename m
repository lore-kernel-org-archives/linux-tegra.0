Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796604042;
	b=A37uOy9jG1an1Kkv6JKQtCYhS31FclS24NxsO0we/60Aq7wBvucjemtsisvRgsSKb9Ee
	 0ZHUMn9XRke5hdLmDOW/FyE8RKNXQSlzvX6FLGMMIQ+WoICQVmfGcKkyRc0h5tvkgDJRV
	 GdhG1LcoEHX31L7nNQVsZuqcbmIChtgAbd7YXAAWhs2PEpmCcjX8nhguCQ2L/7HE2GXhn
	 Rh1R5c1wlc6xthpSBDJsX8aN1Tb7FYjIO//gaP1giHi0COKOeHYLEPUXDJDh50v+F5WWw
	 ZZ9aXWdbTHg/5+EpSzivOllYOcsFVLxGrxxK6myWzZUPgIndPfjcQ+1qbxo4AyA+LlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796604042;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=TsVjNVuDQY6vbdBfoIu+4lmUfNImWqs1Sju6Z6En/zY=;
	b=hVH4Al+cizTeLpCQYi33hyDHWzS1Yp8n5Ra7chCyRYH0nSSlwHNrACpeFgqmFCsZnXty
	 Ynjp6oT7KbmB9gt/Dkuw+vuHc8E5vDp1Bw7BC8PFl5QQIk/EHZLCJDltmcacv0PV6smTR
	 VsODjzUWNO4QyuFbaXWcMWJ/CwgNJbLT3xJsKYEI/2uDZ4KbNexFDHO3InxcVMRVu4onS
	 jvUSF8IanI32mbYhlQOrSAFIR/HlToDL3DlB5xCBizlFqFubHqlV96iZCrqZsKIc1pl48
	 Pwig4/JfVVMDQ7KK3k9SWgAHWNB1THAvEUWzaq+gBPhNuBqMjH1C4YyjPKJS9P695cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IFF3JTOl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46B39606A31F;
	Mon,  7 Dec 2026 00:40:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IFF3JTOl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60B241F00936;
	Mon,  7 Dec 2026 00:40:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796604041;
	bh=TsVjNVuDQY6vbdBfoIu+4lmUfNImWqs1Sju6Z6En/zY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=IFF3JTOlcmMDYc+dk8T4prA8qSbly2TfGT8nGwlf8FwfYO7muqRRkn54x/XaYbuTh
	 3TWHoH570bR5uIWNCzX1WkbPX8rzkY8qsdixBgjd6w6FPEqZ4bLJGl7SY7CWATbgUX
	 UBzJ8DutmEzIgh0Cex23tEPYORm3xvqWdgTlS1t+YpvenEWMz6LXSH86kMN/s/CKwD
	 K8GAJLZCnxdZtXjZMq4axWYlxjjoXGbYjXjbHh39hrQrs4QrNUfLwnFg87A7gQqI8d
	 Ojl5YcklnBR39agVKaV0mqHASy3mx9TJQLk31URgkaq3TZKOgwjgaSWsi2LbRm8Cjn
	 29dLh3r34dqtA==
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
Subject: Re: [PATCH] gpu: host1x: skip trace payloads after mapping failure
From: Thierry Reding <thierry.reding@kernel.org>
To: Slavin Liu <bolin.liu@seu.edu.cn>
Cc: thierry.reding@kernel.org, mperttunen@nvidia.com, airlied@gmail.com, 
 simona@ffwll.ch, dri-devel@lists.freedesktop.org, 
 linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20260913125128.109827-1-bolin.liu@seu.edu.cn>
References: <20260913125128.109827-1-bolin.liu@seu.edu.cn>
Date: Mon, 07 Dec 2026 01:40:37 +0100
Message-Id: <179660403798.311732.12403904361130460762.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1111; i=treding@nvidia.com;
 h=from:subject:message-id; bh=xuMO+G3s6gdO8VAYTA4z0w2nTpklFYBdonX6+wOa99U=;
 b=owEBbQKS/ZANAwAKAd0jrNd/PrOhAcsmYgBrFgCHHLsz6G2xdApgO8g/vbAjeVDRV2M6dEByf
 2t0Ib8N5PmJAjMEAAEKAB0WIQSI6sMIAUnM98CNyJ/dI6zXfz6zoQUCaxYAhwAKCRDdI6zXfz6z
 oQPDD/sHfTiNolj4IWvvHuvIfG4cTCjXc1zI2uFzsDrIse1NbygCmtAQWX5x7TX4LG55DZcl4mj
 wNkjY/nmGxetUyTkQ6xmXU4Z4d7wQ3+gw94j64qkulmzDNl/OZf5o7O5DmgxPQ8wjzIjM0lRQxn
 s/RUvkDSxk0Zw886f73Ibz4LrRO4+VpxZyRi2+XulIpFXuo9kc7ZqOrfQ/2uzI9UHMamKeosr81
 vkukHSuJIUp+ENw9FGx1nY3wAiXKEHDvmQFj9lcZwpk0jSpEth5scU8uOWMvxIQWYjQCcdvDXB0
 sdiYHe2XnIQBD4CjFZY6fg/M8gnCvEPTyd7MsXTGLin6hmyX1hn/aoqfYjp8luC1ENBNBubLH8k
 zpdKYEEP+xyrTbLxwGRfcWLaSk9YC0bucT21oZXVNlWMaRuOfS2UltUVh5s+wMHHcslVrK+yUqt
 n2rEgJ3fQUcspzBAYPzvVP29zEGT2tvfC42+qvrepmfbd5RpC3vDi3+VvQKE8KpwLZByxKM2Dlx
 AMjFgX+d5RrO/lcysdr/6W77orOxcnYIfS417Z+qvZkn5krve46pNFJnCsApEskb8+hMK0Rph9c
 OQ5pdoYtXAIibnqz7/eFzWqKpHHWiFLlklwCQSpg271+SsRlLGiA+tdYbNbimnusU86bqJmTNm9
 4BHtaNIHhXuZEzw==
X-Developer-Key: i=treding@nvidia.com; a=openpgp;
 fpr=88EAC3080149CCF7C08DC89FDD23ACD77F3EB3A1

> Command tracing maps the original buffer independently of job pinning.
> An ERR_PTR mapping is non-NULL but is not readable. Skip payload capture
> and unmapping when this diagnostic mapping fails.
> 
> Detected by static analysis and reviewed with AI-assisted source auditing.
> 
> Fixes: 3f257bc63c0d ("drm/tegra: gem: Do not return NULL in tegra_bo_mmap()")
> Assisted-by: LLM
> Signed-off-by: Slavin Liu <bolin.liu@seu.edu.cn>
>
> diff --git a/drivers/gpu/host1x/hw/channel_hw.c b/drivers/gpu/host1x/hw/channel_hw.c
> index a8251ec0810c..19949c99c427 100644
> --- a/drivers/gpu/host1x/hw/channel_hw.c
> +++ b/drivers/gpu/host1x/hw/channel_hw.c
> @@ -28,7 +28,7 @@ static void trace_write_gather(struct host1x_cdma *cdma, struct host1x_bo *bo,
>  	if (host1x_debug_trace_cmdbuf)
>  		mem = host1x_bo_mmap(bo);
>  
> -	if (mem) {
> +	if (!IS_ERR_OR_NULL(mem)) {

Like with your other patch, host1x_bo_mmap() never returns NULL as far
as I can tell, and the commit in the Fixes: tag explicitly removed that
possibility, so this should probably just be !IS_ERR(mem).

Thierry

-- 

