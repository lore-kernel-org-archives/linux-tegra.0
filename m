Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415285;
	b=DoVfoDylfZVwKJ9AfgqHxD24H+56QxJ4ap1mJZrqJIR9I/FI3sfJAR16uP7hA7tFUd1T
	 cAtV6IMu0LI27J0Qfcge0rpue4co3CWU+EEQYNf97r1w7VTTybJ5Bl67+l6jC93wawKoK
	 4Ma0JjcoH+IY8kTC4aT8wBHdtvzGSHtVlqipSWV7upFJVWLQvIvjIAAQ46WNUV/VxXKFa
	 Luino9xx8SvATGbaYuuKdbbds2lgyV3++GKP8ABZ1AL25auxerfroYtkdNqnMSIK1JLoP
	 6ZJJ63mOMilgi/QaYteF2JL+CXzD2r3QKQxS498uDp5W0dACPkys5LDaTj1pqq3Zm6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415285;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=uUtRWh7k6s0GYDh8U/qwNZcTelYhVazHG0wfN/RvBns=;
	b=4dQUc2YAHhhOGbg/YDu42CMzB9hnebFf1ty6px6WUWAycW2TA2997yaBo6/iY6G7gsnT
	 VOF96CfkOcqFo5GE1aVU3M4h8HW880XdsDgE+HMRzbFm2c5kzm/q5twGh4fQptjhbL906
	 rU1fJtx3mhYJ2T+QI7YG8gqrXGj9jv0HeQ/Ff2XVRfjJasSeG+eZYZQbXhQB+unQ4KRPB
	 rsRkoAi/iCqM2jZ+oNh6DnjlCfM/fOKGlILMpvItLtAE2C8wEfzL3iVUcYcdiyy4lAjtp
	 /qTdAe7RZnWxxUTtciNp/UxFX4X0mJJPdlKguwcLUviteKFjlq5Ta6Yl/TfwfgWt4bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SaCS9MVM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD1F3606A31F;
	Wed, 16 Dec 2026 10:01:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SaCS9MVM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F2F11F00936;
	Wed, 16 Dec 2026 10:01:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797415285;
	bh=uUtRWh7k6s0GYDh8U/qwNZcTelYhVazHG0wfN/RvBns=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=SaCS9MVMdD12Eo6YRhRnQnHJ8APQKedYb7uTvsYkls2p1PvculyEMw/6Q2byDmNkl
	 sVPydHhShK/nH5taKJUFI3fCBxOlsCEGG3d4cyX/dlapxJlbTzo1aVuotLJHRdexBC
	 vz/bFWhpJh5jYfG+Y1hVXG4rQWoLOSKmEY9XPEF/a7/LUU3e/tdnXDeJ+/Wy60LQo0
	 x1EgHFyqq/++n4vGNZofOL7w0ZkwMRH/DxcJFEQvseYcKOwWViLp/hLt33mfGT4Q66
	 076TL5VtLGlHBEKXbzrfJMtQBYtXRropwLs94FxrjWRWGs5gYH/QWY/HxrBKKAyfUa
	 p0UP0Ha+qo4TQ==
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
Subject: Re: [PATCH v3 1/6] dt-bindings: gpu: nvidia,gk20a: Require the
 fuse clock
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Mikko Perttunen <mperttunen@nvidia.com>
Cc: Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Lyude Paul <lyude@redhat.com>, 
 Danilo Krummrich <dakr@kernel.org>, Sasha Levin <sashal@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
 Aaron Kling <webgeek1234@gmail.com>, Diogo Ivo <diogo.ivo@bootlin.com>, 
 Svyatoslav Ryhel <clamor95@gmail.com>, 
 Dmitry Osipenko <dmitry.osipenko@collabora.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 devicetree@vger.kernel.org, linux-tegra@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261216-nouveau-fuse-clk-v3-1-9985d8d6ced4@nvidia.com>
References: <20261216-nouveau-fuse-clk-v3-0-9985d8d6ced4@nvidia.com>
 <20261216-nouveau-fuse-clk-v3-1-9985d8d6ced4@nvidia.com>
Date: Wed, 16 Dec 2026 11:01:22 +0100
Message-Id: <179741528213.27955.6364819737692268504.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 12:11 +0900, Mikko Perttunen wrote:
> From: Sasha Levin <sashal@kernel.org>
> 
> The GM20B on Tegra210 often fails to initialize unless the fuse clock
> is running while the GPU is powered, and the GPUs on the other Tegra
> generations are expected to have the same requirement. Tegra194 already
> describes the fuse clock for its GV11B.
> 
> Make the fuse clock required for all of them, and list the exact clocks
> for each GPU instead of allowing either the reference or the fuse clock
> as the third one: GM20B takes the fuse clock after its reference clock,
> the others take it after the GPU and power clocks.
> 
> The nouveau driver keeps treating the fuse clock as optional, so device
> trees that lack it continue to work as before.
> 
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> Co-developed-by: Mikko Perttunen <mperttunen@nvidia.com>
> Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
> ---
>  .../devicetree/bindings/gpu/nvidia,gk20a.yaml      | 54 +++++++++++++++++-----
>  1 file changed, 42 insertions(+), 12 deletions(-)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
