Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435843;
	b=3iavEkOGjr8HLcFMV0pC/YTKI/DS4FP+4xH9ijWWrxFocc6bswhG8GtNs5xw2wasV7Bp
	 hE0WMnTu7lufczNk0mKI2mkKdla5vQj0zJyAviH56iXtInxyJZpVMppNPcUY36xPlCQEe
	 4bJJ3diKjHxpKprS4nfi2lPZEI4T51zb15FfCaCMrbare05e7ZvXpV7PUWRCP9M+uoFQO
	 K+wPebPtJGm3GClMRVQMhZs39w2GKfwiRu6RqcVD6btCyfJPzrbSv7bl6y0hHW99J5vRz
	 g17TumhktEaGlXtsTyU92/5XQkkPxibZ3PFtO4yrfcacESPoJ7IyvH5ly+19Vf6yPJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435843;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=7jyLNl0QJRNZxnBkly9KXRg2CD81oPan08644G8dHqQ=;
	b=pGtabqHiACI9uYbl48rkKwuw182y7kCTw5n4T1VcwjaNZxsZDRUxaWn0M3mmETrODwwL
	 TSDQ0+1Yjbo2j77a0h7+ASn6ED84/83t7f1sCZdPBstvLZZvHZl6qxXdXIo0kBtthIb2/
	 lM/vg16/wrk8ufCpC0lR5BmZOMikWZQ1Pl87OZVGqZd5/A1jdF7BoYPPH0M9DYZrsNvTJ
	 3uVR5Mf17bYsi2BaVyCn8kqGOhBE9PQOZyIFhsAEvUneEzPsuxfxvxvd7hb3oDMaTJxDY
	 Nf52iuCYOYLWcQdCstjiwgC74mx+fC/hmxdAJgNZt89zn6jBll7YmPWt7IDf+Rm/rhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=e+3Dyb8Y;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=aV0jA8xF;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Y3Ta32jv;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=4cfI9haV;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86E86606A31D;
	Wed, 16 Dec 2026 15:44:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86E86606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=e+3Dyb8Y;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=aV0jA8xF;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Y3Ta32jv;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=4cfI9haV
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 1D200220F6;
	Wed, 16 Dec 2026 15:43:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797435839; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=7jyLNl0QJRNZxnBkly9KXRg2CD81oPan08644G8dHqQ=;
	b=e+3Dyb8YHwYlIWBs7HepftquJ5N86EbZd1JQJzYDG8dmp38j2O9T0l+T3780UEH/LaFFll
	HbBy1UbC+Mnv8jVTDOAIlY9Wp/SN3jwnDEh2UZVgAAlHOI6ANdTeBbiTkYLKqpYSLib2OV
	+OndpOekaNwOwW7Nfe4wbaI6hoH3rAI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797435839;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=7jyLNl0QJRNZxnBkly9KXRg2CD81oPan08644G8dHqQ=;
	b=aV0jA8xFdO3HDrk/0JvIp3iRhNKuRzizZEeJ+fiBaj9PtY0ZnXwaMcMAkTktzMPvpeXlIf
	HZ/q58jLArTIuHBA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797435838; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=7jyLNl0QJRNZxnBkly9KXRg2CD81oPan08644G8dHqQ=;
	b=Y3Ta32jvPiQnk9XV3YPavI31YwrYE5nHFi7cFW30EmNyLbBQpF14lsR2St3UxXt6QR2BPc
	BOtzxZUy/Jge9ybx+8fRghD0dCqaGrz4Dfd88U6ZxEFP3T2VbIXCO+fHF8aiCCmPweLwy5
	hAm2Nq24NcC3noRMzMSQiNPx97ZagfU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797435838;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=7jyLNl0QJRNZxnBkly9KXRg2CD81oPan08644G8dHqQ=;
	b=4cfI9haV5+Py2VlaB/Q42lpn2UnQ8UkQIKWk8UAkhSt7TiQ++lzO/0+cDoyJ22woUpbJAM
	PaLrhq4Z5+CyShCg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E4C7613408;
	Wed, 16 Dec 2026 15:43:56 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id KNCzM7yxImtqcQAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 16 Dec 2026 15:43:56 +0000
Date: Wed, 16 Dec 2026 16:43:56 +0100
Message-ID: <878q1p1b9f.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Minwoo Choi <binast.c@proton.me>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	"linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>,
	"linux-tegra@vger.kernel.org" <linux-tegra@vger.kernel.org>,
	Dmitry Osipenko <digetx@gmail.com>
Subject: Re: [PATCH] ALSA: hda/tegra: Disable clocks when reset deassertion fails
In-Reply-To: <V7R_Z9xtc0-D6w4Wq6qi_UnNev_l9tRD8C0QiDmFDOvVD4CSL9laqDXf8jseUrhMquHI-dkcR8BVbh8LPz6vruoeaVEdIXYgkxiuEuxL1rg=@proton.me>
References: <V7R_Z9xtc0-D6w4Wq6qi_UnNev_l9tRD8C0QiDmFDOvVD4CSL9laqDXf8jseUrhMquHI-dkcR8BVbh8LPz6vruoeaVEdIXYgkxiuEuxL1rg=@proton.me>
User-Agent: Wanderlust/2.15.9 (Almost Unreal) Emacs/30.2 Mule/6.0
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0 (generated by SEMI-EPG 1.14.7 - "Harue")
Content-Type: text/plain; charset=US-ASCII
X-Spam-Flag: NO
X-Spam-Score: -12.30
X-Spamd-Result: default: False [-12.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_EQ_ADDR_SOME(0.00)[];
	ARC_NA(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[8];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[perex.cz,suse.com,kernel.org,nvidia.com,vger.kernel.org,gmail.com];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,proton.me:email]
X-Spam-Level: 

On Wed, 16 Dec 2026 15:03:25 +0100,
Minwoo Choi wrote:
> 
> Tegra HDA runtime resume enables the bulk clocks before deasserting reset.
> If reset deassertion fails, resume returns with the clocks still enabled.
> 
> Disable the bulk clocks on that error path before returning the original
> error. A QEMU KUnit test injects reset failure and checks the clock count.
> 
> OpenAI Codex assisted with source analysis, code and commit-message
> drafting, and KUnit test preparation. KUnit was run in QEMU.
> 
> Fixes: 87f0e46e7559 ("ALSA: hda/tegra: Reset hardware")
> 
> Signed-off-by: Minwoo Choi <binast.c@proton.me>

Applied to for-next branch.  Thanks.


Takashi
