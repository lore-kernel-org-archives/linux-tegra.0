Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657791;
	b=ZBQ7MwLgARFeN9dwRINhaYzPKyVNcckteyOqic2ioLxolr8rmriSw9Gz0gco4KBWi5tn
	 +WU9HTxjgD8t0fpHFg/pYcp/nguD6WvZfof12KQuDtBG9g+st2kmIgnIaEDI6DgPOUViY
	 NyVnwHQfOdRW17K7loGTnqhYV1aOvznoljDe6PfX00YBmqOdnkeLcRcZp3MMQ/fZoYXiV
	 2Ob+Sg+oyvz3Hgl8dKbkrMiq2gQ8R6oyea8WMF4zyWsiM5wizTvhjT+zQEbmZErz29Kjb
	 bWJIZfJarNIGrEX51KruHx0YL+lEMQ/sWRi77sGzmUE0KTGxluL8NAl+asTTWEDd77A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657791;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=kQiSZOp5v2EviKMuONX52ND+MDcmEplPqFdmbAjknPw=;
	b=zMDbOZ+D4SX8vV7XikKbMjX4deKGLVGd2irbESmzAY2XmWO+IA+MDz3PL/ygaZLRjlLw
	 AV9JFIMulok7X2sXVIRamlNSsmat0plf1yGuomr473gulY+10rP+ET9Jvrh46YUO4F1Y5
	 BTeMuOry3h1WGjNwTN6y4/4ZD3Gi+Kuo9PKNg7KhkbiMpH6mwhywlJFANH6zoutO7XGcw
	 odzdz534ISRQ085q2sf97xFHRKg6yJ/p2n8dVpydWxb6nJZJJh4QjpF4Ur/QfACR81POf
	 DLlvs3if0A01sRPO0e9VKK+MVUG74GzjF6qkrn9ea6VEyTQonwvWpzQrGG6mTivgC4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EPUkWaf7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 929D1606A338;
	Mon,  7 Dec 2026 15:36:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EPUkWaf7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1ED661F00936;
	Mon,  7 Dec 2026 15:36:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796657791;
	bh=kQiSZOp5v2EviKMuONX52ND+MDcmEplPqFdmbAjknPw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EPUkWaf7zs1dK9Vss25zNTCJG4ews1/8Xp27++zpBCNPqwYqkfk6+MMKh5e+rrZyi
	 GuI7XiXx0UrtYhrZXAg+9mlGxiiNJucYtSDDefEmZ8SDH7k1dOuzW/YU8jZRb68cFn
	 TlsFjQ66vh4v9p3o1qlfvJrvEJ9izuJ/QAiuXMv+zjW6xMb414f3hrLpbMaZtD6mGF
	 2UfbIEHNEY4smIxbwLLnLbeJzBOb2gt1p/hB4VUgIZQFu+3Flw45keHULSwIxBJLHz
	 kMnlJ1r/3CsE6HHXANzkwY89tZ7FSGK/8XMSdT/9RzHVGDaRYRpAWqr5xqhB6UG3hI
	 0q4PyB0rexLuA==
Date: Mon, 7 Dec 2026 09:36:02 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Svyatoslav Ryhel <clamor95@gmail.com>
Cc: Sowjanya Komatineni <skomatineni@nvidia.com>,
	Mikko Perttunen <mperttunen@nvidia.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org,
	linux-tegra@vger.kernel.org, Jonathan Hunter <jonathanh@nvidia.com>,
	linux-media@vger.kernel.org, devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v2 1/7] dt-bindings: display: tegra: Remove Tegra30
 fallback
Message-ID: <179665776230.448199.7285469555425837401.robh@kernel.org>
References: <20261125112613.237333-1-clamor95@gmail.com>
 <20261125112613.237333-2-clamor95@gmail.com>
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261125112613.237333-2-clamor95@gmail.com>


On Wed, 25 Nov 2026 13:26:07 +0200, Svyatoslav Ryhel wrote:
> After further investigation, I have found that Tegra30 requires a slightly
> different programming model than Tegra20—principally, the maximum VI clock
> differs by nearly a factor of two. Additionally, Tegra30 does not require
> the APB_MISC workaround.
> 
> Therefore, remove the fallback compatible and add a dedicated compatible
> for Tegra30 VI.
> 
> Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> ---
>  .../devicetree/bindings/display/tegra/nvidia,tegra20-vi.yaml | 5 +----
>  1 file changed, 1 insertion(+), 4 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

