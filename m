Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796607111;
	b=xc9TC/Is4+QJS6rjQdHTL05njZ7z1XTQEv61CV+ck6n/RaLGdw0QFQzDmZxk0LXUUkpt
	 u/SUimKb85T2RqY4+aLpznZ2DrpC1WQuDNToMaVMXmwZfWMWP24lR/+8iEFhBFmvyUamk
	 zcmw3aoUra3Oo//Bzz8RqMJC6eOxr+zcEBz1NtZ9jIpOy9qjSS+N7nq5A7StMMjV87JAb
	 aK58MTd4B7AYAvII+NztKQTMT+y7YbhBHmIivo/kWF+VHoWYk4BQGBmUVYLceDCLZriUZ
	 MjdBDO5feM/xwObQgd2b6kQ7jTIZoUem2rfzY4cEYGo/Vk/mP2AYN+jQ6eRU7aY7iWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796607111;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=8o4Vj1T+rJmDzv+U/lMeoZJ77timJV2HaqYVYtoOKjo=;
	b=eQlCqHd2YrkV9X/oiu7jWQurJ+aKfdqkfOvWtOmWEFITaK0GVdfsWwnjQylbgUDbOywj
	 8P2HGpy6NKSWWUjCkAIqeZDYVvnK/OJwoTzwZhQKkoBwbxLO/nPO7YBkUURTbpdyoNMJ5
	 zYOs1ERGN8d3ht/4eRV/yz7//AzJXa4ZcVsSMm5Yx3qHtRdfQ2/C855t4/9Nb2oZFrT3w
	 I2CkG7WQSjmOVlBiO+21pPBAoO4Mq3yhStxn4/TokgwzUOpFLKC06Bap0ukTIDfjGHTD1
	 fQNzP0VQ52lDVplADK6soZO3x+7pQ5DbzKFqsBzfomN5b6AB42vDajTsd6f7KL1wHiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oMfnzgGo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C8E6606A31F;
	Mon,  7 Dec 2026 01:31:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oMfnzgGo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1983F1F00A07;
	Mon,  7 Dec 2026 01:31:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796607110;
	bh=8o4Vj1T+rJmDzv+U/lMeoZJ77timJV2HaqYVYtoOKjo=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=oMfnzgGoqa5DlYWDoPNgvpNabvKS3eh+h2hKQDrv3pq7LJHAU1iecqnSdNU7yb0oH
	 IX+zff6EJsxhYqoNeDmsiWzMFbJN8Q+TKqKDbPtAsfcWCYCO+KCccWWtpODuXI//r7
	 +VaFPLINoVXVngV8HLvrZyg/NGGzn8/kxrsP4T+pDXS4M5yAVA+ak59Xr0c99S/ilY
	 wY4xHtC9Hjls0CfhHAbuFYwGvMBN+OSB//z4Y7tcojyKaDYOXiL8qJK2vcq4oVPDF+
	 P/ZJ1uzgr28Speb7R4ZYD4wKujs+ADsd6nDgwFVhyOOGvP4y7oyNuqjYW1A0WwToU9
	 wnpMMwRLvfpTw==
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
Subject: Re: [PATCH] firmware: tegra: bpmp: Free SRAM on channel
 initialization failure
From: Thierry Reding <thierry.reding@kernel.org>
To: Haoxiang Li <haoxiang_li2024@163.com>
Cc: thierry.reding@kernel.org, jonathanh@nvidia.com, 
 kees+treewide@kernel.org, pdeschrijver@nvidia.com, 
 linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261118135258.2368093-1-haoxiang_li2024@163.com>
References: <20261118135258.2368093-1-haoxiang_li2024@163.com>
Date: Mon, 07 Dec 2026 02:31:47 +0100
Message-Id: <179660710787.311732.12117467601189767743.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1056; i=treding@nvidia.com;
 h=from:subject:message-id; bh=SlX/cqswA9rMUkCEXpvFGwP435Vqf0jnkHbrVIVFrfs=;
 b=owEBbQKS/ZANAwAKAd0jrNd/PrOhAcsmYgBrFgyExJbho6A7Vhp8Hk+RxEojyUbZQlb4cEd7e
 AqPFRSGjV6JAjMEAAEKAB0WIQSI6sMIAUnM98CNyJ/dI6zXfz6zoQUCaxYMhAAKCRDdI6zXfz6z
 obLUEACVUQSakdVl3vst2J6nmghFbAzY7uxmFQRGv+7q0HUpweFGTmdwKInkl14nPZsRzKcspvq
 SeKS4FmNhmwsVt77BiFt+1oihoCOi64AOpZzlwRP/Ml8/ZSlnupO6LfR/ckEgBilQROek8JhqBj
 l3M0CWztaGVhjMnc9btcqhDy3rNghtUf9FQka4HVPDINAq4khg2v3oULQNWQ6yb8RY3RnG2Tl5A
 lrWbHLnlI+pcFTuqZeg4aKrb2Q+BYHFsAV3170BS2YHlmN7icYr+PE4yl5rU62n/GWAUx+fqLb4
 wyadl4BMTGoX51L93OvhUhJi9GVwyjqvW0iZKyZpH6IgCQLNinkuPpShc22C0OkO4q62mCOFw+d
 7KJcQ54PTPUIG/n+6E8vyWLzUnn7eJbLI6HprB/qS6AgaLVTaYVdFhDs73R8z3XzqrGA6hNrlD4
 QBfai6sKmsANYaEDkHaQWww34PGwu+7Cqgbv8NnbKeuBLP1+7mjMMApyQin8hHVZyDfk1El4klv
 pHp0D7/pLEGY/TJCcuVIV496jK89T1uDCf+qbzilSWt9/rB8HSei0UPIkYSY1cJi0BxYpx+x/kj
 tzRjsr+1P+C1/J6CR8WMTfwP2aMMpj+xCH0s6LyJWwHxCyYMR0gxQCs58bi67AUbQufs+l13NtH
 2muwUyeyQRX3EnQ==
X-Developer-Key: i=treding@nvidia.com; a=openpgp;
 fpr=88EAC3080149CCF7C08DC89FDD23ACD77F3EB3A1

On 2026-11-18 21:52 +0800, Haoxiang Li wrote:
> If TX or RX channel initialization fails after SRAM allocation
> succeeds, tegra186_bpmp_setup_channels() returns without freeing
> the two SRAM buffers.
> 
> Route all channel initialization failures through the existing
> teardown path. Check the bpmp field before cleaning up the TX
> and RX channels so that teardown skips channels that were not
> successfully initialized.
> 
> Fixes: 2abd484ca48f ("firmware: tegra: bpmp: Add support for DRAM MRQ GSCs")
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
> ---
>  drivers/firmware/tegra/bpmp-tegra186.c | 22 ++++++++++++----------
>  1 file changed, 12 insertions(+), 10 deletions(-)

I don't think I'm going to apply this. If we fail to bring up the
channels, the system isn't going to boot because we can't expose things
like clocks, resets or power domains and half the system is just going
to end up deferring probe. Cleaning up really isn't necessary when the
only thing you can do after this is reboot anyway.

Thierry

