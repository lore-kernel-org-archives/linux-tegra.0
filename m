Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515118;
	b=ZGX7FIXBIlYRxFUMyjKHJn88Vk+Y3elZat+Yr/AE4dRAG5wt1PrLbb9ZmUo24rPFZ1Di
	 gXpug3gSmCxGRGhi4fsh3Xn2EvtcbjwCCE561peUD9uF272T9gFGVwLd25k4vDJSM7OJ+
	 2JwUkrVb5yaztw8Ma/0tijv1BAxb9Oj5vibLY4UteYBx6j2TwNhuYMFKXqcI9ie2V5SLp
	 JC8yFTezVwzEZdYIxOpzr1pDzaF5Iz/J9VegoiVRTyZFGDfx19gNJrmejm/lB9RLk2Jd7
	 FmWIseYNZwDPLUeYCQsPSxYk8mVvjPWmhZFVEOfVdiU2Uzyos8L69wJoKpQ+kdRW5ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515118;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uYKTngeLR9h/8dsWcF5gmUJWxc9pKvU/xs9D0jy7Fi8=;
	b=x3PTNropPav7uee/AYqk/j7Ge43kdol1hI3modfvptd2qCuT8/z7GrvGcOPAFFCweFsB
	 eUhv54VIcMyrRQgCMIFvIwZHc5R8Tq63xw3SGdv9GOK/J3e2IOalWzJ68Hs0VjJ91M8d9
	 soFmVdxxqktpQnXMJYJZZ5c2krZ6kWPY8ZllTjN5ZxZZMpx059XCmMpqcCWR+ePJvUo8t
	 B3tE3GYNHlpXduh/6mNm5sqs0+vxmLBLEXF2y3Mbg9ltnFhKNbWLvAZas5aB8trAtjZB/
	 TRzjwm2wa4HUcVLxadvRjBHSD9999dgqqs8TYnBnlcrOntCK5y4vfH5H02c4HKsLh3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mLnJ3M6D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43E58606A323;
	Thu, 17 Dec 2026 13:45:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mLnJ3M6D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86B091F00936;
	Thu, 17 Dec 2026 13:45:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515117;
	bh=uYKTngeLR9h/8dsWcF5gmUJWxc9pKvU/xs9D0jy7Fi8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mLnJ3M6DdhedP19saKvzd+mZUuteM31w6KgN2LQ1RU8+5whlKQXvW/pSzhlA1UQK9
	 g1KkfvRGl2Iw4H0EjBz7MOCMRRdLZSMqu3p/NGWjBdeTOgBY/5WEU2wCgpPjYYMAHx
	 xOcCAvhYT4pKFkKd7Frt5P1feksmEZJbjhIpnUvwQFRHb9Pm+QVmWG8XSShwEXVMZz
	 f3cHL5AdVvWQzYeYfG2r4otx6JatqG0HVdiT0OGFqCEsLMcRIafaoeQrtrYms0l/mN
	 mn4mY/sWRRlCJ/juflbDTd8MO6YKvgWcAzxw4HhPcGJTFWN/qpTI12Z3+r1kPtbWhf
	 elBfNt0VAiW+A==
Date: Thu, 17 Dec 2026 07:45:16 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-tegra@vger.kernel.org, Thomas Zimmermann <tzimmermann@suse.de>,
	Simona Vetter <simona@ffwll.ch>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Mikko Perttunen <mperttunen@nvidia.com>, devicetree@vger.kernel.org,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	linux-kernel@vger.kernel.org,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, dri-devel@lists.freedesktop.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Jonathan Hunter <jonathanh@nvidia.com>
Subject: Re: [PATCH v11 08/13] dt-bindings: display: tegra: Document Tegra20
 RGB port
Message-ID: <179751511466.3713350.13939689071627770450.robh@kernel.org>
References: <20261216154956.405944-1-clamor95@gmail.com>
 <20261216154956.405944-9-clamor95@gmail.com>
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
In-Reply-To: <20261216154956.405944-9-clamor95@gmail.com>


On Wed, 16 Dec 2026 17:49:51 +0200, Svyatoslav Ryhel wrote:
> Document the single port used for the RGB output link. This property is
> already used in device trees, but was not documented.
> 
> Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> ---
>  .../bindings/display/tegra/nvidia,tegra20-dc.yaml  | 14 ++++++++++++++
>  1 file changed, 14 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

