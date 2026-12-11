Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001079;
	b=CNJhxmYCKBvlavzpmAfUG0Qu7dhg7+gkvu6ep++NUz3V9UL25m0VvJBXEWFNUBW0edBx
	 uvG7oLeJl6TmYDguJDKUJz+8lSB2sqqpeJ4cXQvQ4wUHukgaY4V4XMgSGKO/GdAmDLikL
	 vsqqL6I2m6SLNrfUrbUzFHwnjFzUgDxrP927y6TJtABeloOtNJd7JgCKqW3nKq4fvChUE
	 JEO2IC/o0ux4fAyIkTfLm+/rsKq3rYRPEDiBJWZwMvK8LLBmyNWGml5ccI6bDVOFr43UL
	 NGSGvNVpypFTlA4WQ1sl/Ce8vxJcCzVqpyWVtgukpPHT/DXw+ljdoHZzPRIPvIT8RYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001079;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IqHTmWzGHIPSNrecVcdqgNB56dtyWBGbTyc+2rgkyGY=;
	b=1LOqe2vdsD+Y51cvpgDIeRV4PDcDSRGUA7c7Uw0anS7h1mWE5Tz3+Gb4fG/x/d03OHV+
	 c5Q2l4zfRb8xTAfGsf3XhNtI1OCw0E1Wop7LZhorAq+NRX4DCCWyDtxu7IaIrsb0Wpmic
	 wsbj0uAlyXxO+oURoXQyT2yB3CnQoSRNeGD2FJKaBKqXalL/nooufnLkbT13KpQB+T9te
	 V4w5WCnVGKJNQlemTwm8TDF6G2w/yArqnJm6SZlZi0o9PG8ojXvVRgsVAD1wmZzt7BDo0
	 U2ssjUOrtW7z4rvQfqf4khJTd4iqfGwWYrdBF+DI7PIh4KTEqKhXX/29PQnZHh6LMbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="ta/Mepz6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9475D606A32D;
	Fri, 11 Dec 2026 14:57:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ta/Mepz6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3DCB1F01564;
	Fri, 11 Dec 2026 14:57:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797001079;
	bh=IqHTmWzGHIPSNrecVcdqgNB56dtyWBGbTyc+2rgkyGY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ta/Mepz6ZO67zBwVemGTMSLRBGjsAt1HewcLVd2bWBUy8l5S8g7trMUErDrjNogeF
	 ZMkGUUyOdhqtxkfGsPdQ2YYw+Rwks6tF5tmOvORH0IrvIseBQvMrAXGQ3lBJaJvQGo
	 1nvg2yW2ZNwOv8MT3+9JralZ+5M2N17/Z9l61u8M=
Date: Fri, 11 Dec 2026 15:57:23 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Jon Hunter <jonathanh@nvidia.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Nagarjuna Kristam <nkristam@nvidia.com>, JC Kuo <jckuo@nvidia.com>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Thierry Reding <thierry.reding@gmail.com>,
	linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
	linux-tegra@vger.kernel.org, Thierry Reding <treding@nvidia.com>,
	Wayne Chang <waynec@nvidia.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v3 00/11] usb: Add support for Tegra238 and device
 support for Tegra264
Message-ID: <2026121109-garden-speller-45d2@gregkh>
References: <20261208-tegra-usb-v3-0-64bea49895d1@nvidia.com>
 <b8a388e2-cf41-464c-83ba-9b6dafee1352@nvidia.com>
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
In-Reply-To: <b8a388e2-cf41-464c-83ba-9b6dafee1352@nvidia.com>

On Fri, Dec 11, 2026 at 01:49:58PM +0000, Jon Hunter wrote:
> 
> On 08/12/2026 13:52, Jon Hunter wrote:
> > Add USB device and host support for the Tegra238 device and add
> > USB device support for the Tegra264 device. USB host support for
> > Tegra264 is already present in the base tree.
> > 
> > The series adds the necessary device-tree binding updates for these
> > devices and adds the SoC data to the USB drivers. For the Tegra264 USB
> > device, the register offsets and default settings differ from previous
> > generations and so the driver has been updated accordingly.
> > 
> > The series also fixes CNT65 register programming and preserves runtime
> > PM state across system suspend in the Tegra XUDC driver, and replaces an
> > unintended comma with a semicolon in the Tegra XHCI driver.
> > 
> > Signed-off-by: Jon Hunter <jonathanh@nvidia.com>
> 
> 
> I have reviewed the report from sashiko [0] and posted a fix for shared
> resets here [1]. Technically, this is needed for all shared resets and
> not just those being added in this series. Hence, I have posted this
> independently of this. There is another medium warning from sashiko and
> that one looks like a pre-existing issue in the probe clean-up. We
> should fix that and I have a patch, but I can send that later if
> everyone is OK with this series.

Just send them on top of these, I've taken these as-is now, thanks.

greg k-h
