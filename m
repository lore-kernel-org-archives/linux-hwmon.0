Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796505355;
	b=GKwN2wOo+An55tWzOifatOMZPJUDjOdGGW2fttrX/Nn38RU9+c8eBOx1BM00Y967wGv5
	 Z+l9dAw6CuSLyxxtKl3gJlVmi6QTuObAaeNMq7gCPWRVUB8h6URFBekbimrxYRHYPCk7Q
	 dYYjppG+eCVdSSABuhtOcW3Y0Yz7TH/2NxvE3tZdYEXEY32w0GRI0x2CRuYU3HU4PJWZk
	 ygzLz1nNvq/NUhmUZuryYjZUKD566ObDJdJxI5aWQW7keiiza5s+Y0wnARtZS9wy/voJw
	 eW3LdCo8btYHa2VZz9dhrILgMGQ0emvSE97vmHHGnEQTmAQiDPVSSUuVXFvESiOwDiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796505355;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=zUMl8KOJypArgp71zZxkfsEXx/umfOJfhDhZy14srnE=;
	b=YK+ijLGqYddZ8BY29OX6tHT7/WvDaxmA4ZDEqJIh0309E6mUNrtPoi+gxb61bm4CVZ0f
	 X4pMREGhHnk7sQZ2AR43mRnEuk3Gpo1TrIA16p4AxwkzBjKD6mmXDVZL5iuNvjKv+wk2N
	 5xB4ABA36A29OBBFII8dwdhjqanqXVCkje0xovhX4VIXYMAV2f+mQm+T5dhqEQY2OlwJs
	 1uYvbwbnHCvvtNAMzaHndvNACIznjTi0UZzf+Rh+U7ewO9UJ4xiGJ3EZOiDFupbWiWknH
	 prlnEkmDjPHpmem/jbHUL3SN34PvfLR4rGFaPXOmnuXyqR+Bua+XggA+q4ZMOIgW+lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nkSYZNIg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10566606A31F;
	Sat,  5 Dec 2026 21:15:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nkSYZNIg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E168A1F0092B;
	Sat,  5 Dec 2026 21:15:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796505354;
	bh=zUMl8KOJypArgp71zZxkfsEXx/umfOJfhDhZy14srnE=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=nkSYZNIgZ67R8oNp2BFih9RyXDrlFs87p+B+TYVQWTqCb9HkckrobtMAoCHjCmInk
	 7CgH/CEBxsMu77ELuF3CFAJoJ3xH+EW8vYrDHScldyv3QTxUTGO6tlszw5k0a3dN+G
	 FeLCpjgvY5l2t1yVceMeoRLPoAQShSaqoP++1eB566avmgEL7kctoMNPZuKtNgy38O
	 9eNTxcQP/jEO9xiFAlf7tIxpgVwmFevVpOdf8EyTzjltqLKgp6OYFXZ892/4eI830l
	 gEIsE4Wf4FxcbxEL6jfb8sv4gjGU6vb2BHMj/woLALeDP2OYWsJWpz91XnqEG+BOBe
	 QPoOzbxYO2VTQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3DC13808236;
	Sat,  5 Dec 2026 21:15:54 +0000 (UTC)
Subject: Re: [GIT PULL] hwmon fixes for v7.4-rc6
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261205184023.4016737-1-linux@roeck-us.net>
References: <20261205184023.4016737-1-linux@roeck-us.net>
X-PR-Tracked-List-Id: <linux-hwmon.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261205184023.4016737-1-linux@roeck-us.net>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git hwmon-for-v7.4-rc6
X-PR-Tracked-Commit-Id: 19ed1ea2376ae7b3b36b96c0965ec1c918060360
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: c612a7d4925cc4d005f011b4930e6543396f2ef1
Message-Id: <179650535331.2352854.11410998420626265830.pr-tracker-bot@kernel.org>
Date: Sat, 05 Dec 2026 21:15:53 +0000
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

The pull request you sent on Sat,  5 Dec 2026 10:40:23 -0800:

> git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git hwmon-for-v7.4-rc6

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/c612a7d4925cc4d005f011b4930e6543396f2ef1

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
