Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227872;
	b=ERQdRVhbF7XZjeUJkBOCel8jABcda48TL6rfksCsQsMvhL5tPP/8q6tF3xoarDtF/1t3
	 /LWDoylnvumJR6g9zpwKtNRGXEaxTFTl5U4u06/gkDfyCdzdPmPx59TYQcEK1Yvyqi+Jz
	 oOegfdDw+l3K+f2u/qVn36nzWEOIOnA0MJZ1jN6K9j3NwldNbt87kZSK/0vlqtXWP3+7O
	 zJeHITcMvy+vR3rgqLUsakLf0MwHwIdgHNPLPlYYviiTRn0Ehkfkc/u21/hGI+QL7y+o7
	 WTufBo0gw4xzoojEfi28HtKJzfnzJ9DaXMKcDAKdeOf+aHmpaOwg2jQwY4764f/xhfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227872;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=fn9QIu1l2VMpB78QiHyJ2X2MIlQ3VYPs164Wy3Ala/c=;
	b=l1nIWUeQw7PEc6jdNssCYq9CtpsxAGroux+rKBac/I6UCvAfrh7VkpiwYLwOPJVomq/r
	 bm8eZYJqc1FQImpCfbrT/ounkdSsPc9vkLtz0x1pod4JBbOpF/PH+ie0zwCtDG2s/VPQ8
	 DWlcaqIZ5IwMgKle7TkQxY0CWKJ0ryHRam3LWeuQP++3h4D1qZOlQSrVkGJrW7OrnMIkE
	 Oydqkrh0scEqqwrfiaVOYOtONAuyx4LzCP9qr1zkASQ/0F0v8u1/LlwltttOcNa9+mA1m
	 OlXXmPscesQo8LSnsUYoUyoZZjJfqi7tSZNeINPfzHLuTOPwjGhAxhk7EQYzXnXeBjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="t/wqqgwM";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=8t9vcIxs;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=JeOO743K;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=TkafhMIY;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88DEA606A327
	for <linux-tegra@vger.kernel.org>; Wed,  2 Dec 2026 16:11:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88DEA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=t/wqqgwM;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=8t9vcIxs;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=JeOO743K;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=TkafhMIY
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 5F3A220326;
	Wed,  2 Dec 2026 16:11:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796227862; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fn9QIu1l2VMpB78QiHyJ2X2MIlQ3VYPs164Wy3Ala/c=;
	b=t/wqqgwM8TgZU5jPJoXS7lNx5n2E7kKUQccgsazl5SlbI7u+XRJCzOECAC+rVFiZfuKmqD
	OU5Ob8sjFqAxnTM6PPu1+x3T8NX4Ttpnl57iCZxJhNFsMwf+ZmNOpwe/uFi6sEv/HlN8fp
	LY1Daq33NtNIxymTB55Xr/nDtWhjCBI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796227862;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fn9QIu1l2VMpB78QiHyJ2X2MIlQ3VYPs164Wy3Ala/c=;
	b=8t9vcIxsntCJvGZ8LVimEAeXL38qAFNVJs2OsiYW+s15vaIJUZh3TBjp5MXDhGt4OQT4ID
	f3F6/eACpY1wt1Aw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796227861; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fn9QIu1l2VMpB78QiHyJ2X2MIlQ3VYPs164Wy3Ala/c=;
	b=JeOO743Kr7XQ58/xoT5Vm5xg3ekN0MVQ0BEhPA7GzbWpCO6Sqx7ZTG5A9Vaa/1qs8Kpt2/
	0rIHn6pLZmAIvyGKXs7syF9cMmjzO23hfIlYxeQdz+S6HW5MyXlXDjn0fqIfaD4eDHPRvF
	vwffE0J2Q7ZAG4FtiKz/Skoa0oWJKqc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796227861;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fn9QIu1l2VMpB78QiHyJ2X2MIlQ3VYPs164Wy3Ala/c=;
	b=TkafhMIYo4YWWZMNCIE8e6EK2VtBG+arsJKEYGWjkcqnOi2cpAW22e17ARoZEqxGkfOBRk
	xqrbogDP4UQ0w5Bg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E03D81348F;
	Wed,  2 Dec 2026 16:11:00 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id /RFkLRRDEGvqTAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 02 Dec 2026 16:11:00 +0000
Date: Wed, 02 Dec 2026 17:11:00 +0100
Message-ID: <877bhrwtm3.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Cc: perex@perex.cz,
	tiwai@suse.de,
	thierry.reding@kernel.org,
	jonathanh@nvidia.com,
	linux-sound@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ALSA: hda: tegra: Fix shortname truncation warning
In-Reply-To: <20261202135512.3768-1-sreekuttan2156239@gmail.com>
References: <20261202135512.3768-1-sreekuttan2156239@gmail.com>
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
X-Spam-Level: 
X-Spamd-Result: default: False [-12.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	FREEMAIL_TO(0.00)[gmail.com];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_SEVEN(0.00)[8];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30

On Wed, 02 Dec 2026 14:55:12 +0100,
Sreeraj S Kurup wrote:
> 
> The shortname truncation check uses '>' instead of '>='.
> 
> When the source string length exactly matches the destination
> buffer size, strscpy() truncates the string, but the warning
> is not printed.
> 
> Use '>=' to correctly detect this truncation case.
> 
> Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>

Applied to for-next branch.  Thanks.


Takashi
