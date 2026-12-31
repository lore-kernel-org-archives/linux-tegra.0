Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798718727;
	b=KXVtgCXYlnTf71dec1b88EWzYetVgo03J5+ZkCvKIJqYQq+Ob79Ep5L+N1nzmSuT2H/E
	 Yg8r4uNW2yyeCZpYScu97M1/PWCRzPAqKoTAWpgR5Kp7nXIbpxUqm8CI29fB/D+x2MQ7h
	 4SG/6B3GR+zomIuR2hK3WO7RMuzg0PFlv5eosvSEi0pSOned66fjMjE59BN78cW82G9EE
	 blaS9xc9LTn6kqgrboiT5qZCCkuwnoEMHHfBCRAxz/zQ8sIrBomG3iYn10yZRJbqFX/GE
	 o2jOXvQ4Hs8jrsMLPzQAyKAvuAE0cSrBgMOIEs35wkJjFsRfMZyScAz5pdMdneQFG3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798718727;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=emgrTMgCu5MElhAnG8wCPSBbs1i1YjJ2aRx0NzUU8ng=;
	b=cZhbeTBo5k67w/hmlmUOrsSSaYxz2CIyxpvTS7vbZivgJrlK2z0pAwTJdS3FAtfcYl1K
	 2wcE3t/MPUijaXKjb/AQwq13d/gcUgYnx5zjH1aRb2nTbcaFikwW7LWHmMvYXUYYnVaIu
	 +6mztkZNvpivHqjTY8lSkjYS1pfG+RHdF6H8lGZmDpLZYqthnGz0z1FUE+avtzJnaDQY3
	 OhPEsggRL6KO9/JMfqgRkbXBVQNItTb1nAl6CdJ4BO3+nKvb7qtin1gR1VWshX4roX8ha
	 SnlMnxGyF8CaxHY2mXtjW3cMexAiTslyU7QTkRJvosbLVhY9m53S3kYDYs3aSe2NkBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rIJbcRvq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94746606A31F;
	Thu, 31 Dec 2026 12:05:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rIJbcRvq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AACE91F000DA;
	Thu, 31 Dec 2026 12:05:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798718727;
	bh=emgrTMgCu5MElhAnG8wCPSBbs1i1YjJ2aRx0NzUU8ng=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=rIJbcRvqJ38Yv3IWPUxwfXrMhcXA90LOFTyZBOHcQGVxAnWSQuobaUnZvMD5bTlPd
	 +3QOy6+/1YH2j8zzFPXjqZCuvjltbnsmzead6ByIzjDIZK6rVnlFHZXeg5tOxWunEe
	 NKJWoDrTiJM15mx5xEvsghgr5yw7faFOn+bVXt64=
Date: Thu, 31 Dec 2026 13:02:33 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Akshat Tiwari <tiwariakshat578@gmail.com>
Cc: marvin24@gmx.de, ac100@lists.launchpad.net, linux-tegra@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: nvec: balance I2C slave clock and IRQ teardown
Message-ID: <2026123110-retinal-elevating-67c8@gregkh>
References: <CAMXf-7kQh559Ooe+DVaLB9umorBU6FQn=dqzbE3wyVOXv8LfTA@mail.gmail.com>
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
In-Reply-To: <CAMXf-7kQh559Ooe+DVaLB9umorBU6FQn=dqzbE3wyVOXv8LfTA@mail.gmail.com>

On Thu, Dec 31, 2026 at 05:02:04PM +0530, Akshat Tiwari wrote:
> Subject: [PATCH] staging: nvec: balance I2C slave clock and IRQ teardown

Hi,

This is the friendly patch-bot of Greg Kroah-Hartman.  You have sent him
a patch that has triggered this response.  He used to manually respond
to these common problems, but in order to save his sanity (he kept
writing the same thing over and over, yet to different people), I was
created.  Hopefully you will not take offence and will fix the problem
in your patch and resubmit it so that it can be accepted into the Linux
kernel tree.

You are receiving this message because of the following common error(s)
as indicated below:

- Your patch is malformed (tabs converted to spaces, linewrapped, etc.)
  and can not be applied.  Please read the file,
  Documentation/process/email-clients.rst in order to fix this.

If you wish to discuss this problem further, or you have questions about
how to resolve this issue, please feel free to respond to this email and
Greg will reply once he has dug out from the pending patches received
from other developers.

thanks,

greg k-h's patch email bot
