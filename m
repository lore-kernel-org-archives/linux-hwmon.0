Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797123432;
	b=oWNoObxJWQfE2iV7HmfoJ6J1bVIWHOautPDP1KUUK0dqBnIXB7gUJTl027T//rLbZf4Z
	 fJAEq4T5Yol1MmbU99zd5avZDCSvPhb/+VFPYqWZFU25HLk0/I+q+neIz8ijKtmZWXk8D
	 nGzUoMne2/ktQlRBy3aDx57GWp8C5JJUFewbmZ08QoBPDZfa3ge6vNMHshUB72L5YItFj
	 6iqV7j0MqVMzAWLpkWhKGHYezthSN14lAkLCbzYgVozZV+QEtVEE8SlJjIMSBFE6f6N0m
	 8thChVpqjSPVM65SmkdV27NFXh44IyibZa+oJF3k+4OrRhYK3XiXACzJ9vGZTlSk22w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797123432;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=vFm5aYA3CcJBMgfxm+GSGfQfr1iYKmDIDqdoTNekekw=;
	b=Tbvvnj2SxzuGDUV3O3eR8KzrBSPy4jlwdy+y8RCycVaqtQcpfa/nvMKOS3nxMwW/2nJU
	 oeOm/6fQDKdsTiw6VjDEM7RGXup+PhzTaZDr2ZNnQd0qFXoSqSb2zuXxOSWu1VwqRtfG8
	 ZPlEvGypz1YhNBzVAF4qKBIoqhwjsUSBqpFySW1RQZjXBF/qitdAnK+ng8jhAO7jUCbfG
	 1EH6vzofgAbpYFAIuOG9Lk/6EbDRQwFDl19B0Xv8FVG12rrDJ/xGqkG9cHX2vjpCrjkPN
	 lrXGUpLCCiYP7B5tbFknJafmYJzTaLy4LH+L3ZJJuMmNVwdb5vprMLikj5TR412iu7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gK3QH2sg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AE73606A31A;
	Sun, 13 Dec 2026 00:57:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gK3QH2sg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26CCF1F01562;
	Sun, 13 Dec 2026 00:57:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797123432;
	bh=vFm5aYA3CcJBMgfxm+GSGfQfr1iYKmDIDqdoTNekekw=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=gK3QH2sgGx30V+bjZdlP6ubZxfNIijbPOzRR6HTyo2o0MSBry+eeyFaH7orxUp2q7
	 jNM8XMxgS+yAXhvWyb3YzMfjKygQ5CHCqVWWnuRzsRN468U7jegJeX7Cav6Mx33zcE
	 W9o9ztD49zBAdSbz3Jvp6zTsod47zCyc4i9tOn70PayoGWqKrkVEvwu7CZuNmWTSar
	 wd20xAfToCfGWCgyEu3es0rJrQpQNZAGj607t8Pc8kGSNIzO88LsVnJ9H7XwBmjez1
	 RWns7Mex469fh9o5I9irtswuUhBAs2Bj1DgXMVdw5riMHs4vm1tuoKspLhvueRdiky
	 U+BffD8e4US+A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CC093808236;
	Sun, 13 Dec 2026 00:57:12 +0000 (UTC)
Subject: Re: [GIT PULL] hwmon fixes for v7.4-rc7
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261212171529.3870636-1-linux@roeck-us.net>
References: <20261212171529.3870636-1-linux@roeck-us.net>
X-PR-Tracked-List-Id: <linux-hwmon.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261212171529.3870636-1-linux@roeck-us.net>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git hwmon-for-v7.4-rc7
X-PR-Tracked-Commit-Id: 4bd63e904a2b8871eecfce5b96fd73dc5e607f96
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 9ce68ccd715a5dc6908edfc434b41d22cc562a2e
Message-Id: <179712343070.1564750.14206215029456173425.pr-tracker-bot@kernel.org>
Date: Sun, 13 Dec 2026 00:57:10 +0000
To: Guenter Roeck <linux@roeck-us.net>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sat, 12 Dec 2026 09:15:28 -0800:

> git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git hwmon-for-v7.4-rc7

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/9ce68ccd715a5dc6908edfc434b41d22cc562a2e

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
