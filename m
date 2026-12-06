Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796601545;
	b=NcggTlP+lQyxkHFckj4lslQ6Y05cJmVq9E4UGjgQloM1LdCt4uKExqTPZaOaSPT381wT
	 RN06bdo2cJj0z7MJScXBKbvRv3DI+XE4jQbWq8ILxQF7zqZkNtsL5La+3tH1KD3T08vj2
	 /xwEuVV4A3i+8EOB6EwaOHwnyTns4kbfA2cqOMo8yJbNNa06NRs0QgaaQlfOkh2WBsEu0
	 ziwN+xPzexzCGITf1uL1y/60Ow1m6l1URxO3dKE/4HUw0T52sNfgtR7dJEU47Lg8mwK75
	 C3O/CPhEP8ioS/RTN7AXcInDUAywRPwbtRafavxqxUqkyQG0UvXblw83zPGJqMcQTVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796601545;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ZKBeteUhG7m4KOW9pbp4VSk6INniPnyr3ZKCkJ917VQ=;
	b=KWD26vRrzDNVREzStRdpqJ37cjT5zPednN1TtHXrJ+oO7thMP21LVI9lpaOBMzfD3QrN
	 2wY2+e1Xv86rwRKQMI1XgBjz+Sb09gx56suqRuy2p4flGvidV1swlCPuTp+dYoO2yuNDM
	 MDhPF0JUXzSDKGs+uY7OTbMIAn8xLAsBtoDmTBnIpm1NEbfh+rUMM36+T5J0Q+n0qFc18
	 ldIS6fSjFH1XC8T7Kt38nifbEvXsEACwqZtEa+sVx/o5oXuzZK6aU4jPlXA9+0d+6+xbD
	 expUPyujKWTVIwJWrDLq7GLNmTiZ05jB1lCbDAB0MrLDrB2KOPZ55e9CT7OlroXocwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lY4h7jSM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99395606A31F;
	Sun,  6 Dec 2026 23:59:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lY4h7jSM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E33131F0092B;
	Sun,  6 Dec 2026 23:59:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796601545;
	bh=ZKBeteUhG7m4KOW9pbp4VSk6INniPnyr3ZKCkJ917VQ=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=lY4h7jSMC+lCiiHbskjUz3GgrDczJ/S1LK1OWSOHR4UgunypeQtP5T4FRb3KR20ya
	 vLj1bEa6j8wXfTusyUw926EFAu5CvhS9GqwWRbDl6Njd1pRvuOMEQFwS7GyRiYq4Qr
	 1GcCxqwY/MtKZcGhdPzZI/BfcJ1gIUQQMimscDAE8xrpgU+hLCxnOr7qBhgSMm/IpA
	 XbOjKqpYedqIxD1g+gtPSu/4KQGXdy7vjNFnpjFZIn/aOzF2jA7tJzWlMAz2IGPttS
	 fsr5cRl2+qONSQEJ7w2E/TdVpSvJ80QIKp2rudItE6wZ7rv0O6me7PQCCBvtgvVXiZ
	 pbnoZYeInATCg==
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
Subject: Re: [PATCH] mailbox: tegra-hsp: Reuse doorbell slots after failed
 startup
From: Thierry Reding <thierry.reding@kernel.org>
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Cc: jassisinghbrar@gmail.com, thierry.reding@kernel.org, 
 jonathanh@nvidia.com, linux-kernel@vger.kernel.org, 
 linux-tegra@vger.kernel.org
In-Reply-To: <20261203092937.3428647-1-jiangtianfeng@linux.alibaba.com>
References: <20261203083330.3300442-2-jiangtianfeng@linux.alibaba.com>
 <20261203092937.3428647-1-jiangtianfeng@linux.alibaba.com>
Date: Mon, 07 Dec 2026 00:59:02 +0100
Message-Id: <179660154274.311732.3134534204212476542.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1566; i=treding@nvidia.com;
 h=from:subject:message-id; bh=PPECvvSCkxdlqmRxWEQGiceMINZtQD7JbVYVW+Y3rR8=;
 b=owEBbQKS/ZANAwAKAd0jrNd/PrOhAcsmYgBrFfbGVJPZcbEolwSh7r2DNX4+TNXg5W1Bmfv7l
 xuIB6FgvpSJAjMEAAEKAB0WIQSI6sMIAUnM98CNyJ/dI6zXfz6zoQUCaxX2xgAKCRDdI6zXfz6z
 oYV+D/4hqYdKlcKn4rQLYCmnXjaS6km+2UPdlh/1R53nRzrrCcihrzPNJqpqcu1SdbVHgSBaUPR
 a4lj7erbqvX+VxfsLZpIo+1JxLCbwvLw4DpHacDJIWCmigY6eKmgE0ZNyEL9kzOFKLvrOlEbJTH
 g+2KE1h6S0ElnvdBP3r6rhdWjE+N/sKXmnBPNVD0y/D5v7Y0ydW14BzyFSgrspV6+KsfG2nQtbB
 6KxmuQVQgOClgiourrQ0kdGpFs1NtYEwpeCABzVXOj2hKFa+/SkpzOilkHRyNtRk9TUqyBMpYIZ
 KnQjHW0Hs69jMuwSkGIIqEf9TdHBWw8RljLw6gUKHyWST+7oILPtyTuP1nJuMnPQYt30dg8EMCM
 7yJvhNhr3REWoJASeAitK4vMe+7l7/G8j9mJJvCcZrvCbNPElHr4O3zE1b/BrR9SY3Y4z47jJJZ
 TyC938sIcDaZGhzFT8o6G0RSoWHMVK5+WHgVslPTuvLzuKpfv+iNHkkiBY9QlyIxpoI90INBz2E
 vIhwSsHbTtYBwdrF5TWEh0G7tweQMOx0FeQddHlX67I89LLUo6hZlWvNsCbbBJDz6sYZ5DJFSgA
 daPpH8fYHz99ZlguptqgsoRfedkC78oUngY1wUl51bCanx3w0Rs3fMPuGBLubrH8yr1xwRqc2w5
 klN3FTVbeHaqxjg==
X-Developer-Key: i=treding@nvidia.com; a=openpgp;
 fpr=88EAC3080149CCF7C08DC89FDD23ACD77F3EB3A1

On 2026-12-03 17:29 +0800, Jiangtian Feng wrote:
> A failed startup leaves the HSP channel and con_priv bound after
> mailbox core clears the client. The next xlate skips that stale slot
> and allocates a new one, so repeated failures can eventually exhaust
> all 32 doorbell channels.
> 
> Reuse the existing slot when it has no live client instead of scanning
> for another one. Active clients are still rejected with -EBUSY, and a
> slot released by a failed startup or normal free remains available for
> the next request.
> 
> Also restore MBOX_TXDONE_BY_ACK during startup. Generic channel cleanup
> changes ACK to POLL, but doorbell clients expect their original ACK mode
> and do not initialize polling. Reusing a slot without this restoration
> would break subsequent message submission and TX-done handling.
> 
> Qoder, an AI coding assistant, helped analyze the failed-startup slot
> lifetime and draft this change and description. The submitter reviewed
> the change and is responsible for final validation.
> 
> Fixes: 0fe88461a0ec ("mailbox: Add Tegra HSP driver")
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
> ---
>  drivers/mailbox/tegra-hsp.c | 14 +++++++++++---
>  1 file changed, 11 insertions(+), 3 deletions(-)

This doesn't apply cleanly to any recent tree, apparently. What is this
based on?

Also, shouldn't we do cleanup on a failed startup so the channel is
freed on failure rather than keeping it bound? Seems a bit odd to do
this type of cleanup in that _xlate() callback.

Thierry

