Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904045;
	b=oxQLsSkRMM1WOJuUz4ACHFHCh8EaXkuMdbrTrQWi0Gq+FntOIvIym+vktxFLWpsxhxW3
	 bdUf3zxUmsQFTDKnON/Xzjhxe8pDoYqrTzCc2FpZfG644/wYUEQ6BxabQfrTmYU1Ev/qw
	 irds+fC3XAF8BLdokdaI4Q0GBiPwUYz9S8SoLB7jaywkoNtLg7u6pBnt4qfoXDPboyDEY
	 ILNU2xFheGcdfR4EJAdsiSMsnTrd5QljWKi4dot2+Bb0NJcKctHLHWd66x9IskuMmO9QE
	 eopu8/SwupGjueJc1XHo4bOxerfWLOzbd0XFpGI2qewrhMj50drLLP2ybo0IfnLJO8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904045;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=rypb/uto5Cwz9WdoYvKsGnlE0P9ZH2x6nFgZKoJv8aQ=;
	b=OF5YVFaP+p4jklVZ14FJAEQurdh8U4YN1Xph7t3115a5mrRqw5F+oSrQ6U9ykGFsjrbu
	 oBuTiz5O2zdLbtxVbhmvXxpY7Flsxucgty/syOUo6zPsVYzE2YNBOTVG0ZcGizcQzrsUd
	 jixqb6UifXGaA7DJrRYBfpCOjhVVx/qpqm0KLdsWdiLKaGw76wxC0y+Ekdgg5JRjaNboV
	 61j6ZGa7kRtEmhDZnlPNGP3xWbSkNDSM3+379KkxdfzgnozaLd0TKu21YcWgQQrLrp9qU
	 4ppG4AJybmCTQ35x6LQsuBywMkg10CXR0kaeeyzps3vvboIuOsYQnPY+h/IvDl/lZWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DDnmZuZF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C3D1606A334;
	Tue, 22 Dec 2026 01:47:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DDnmZuZF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A5B81F000D9;
	Tue, 22 Dec 2026 01:47:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797904045;
	bh=rypb/uto5Cwz9WdoYvKsGnlE0P9ZH2x6nFgZKoJv8aQ=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=DDnmZuZFV4BBNl+kz5ybex8PDBcr+tn46gc2nEbSM8X1wnzjvFsRF0zLs28d+cMJL
	 1kdqwky6UrG4KtO4X7zojWfLnMVt3RQIM1vbkFNYQhzDJf4EompmTGcpEqNHWK6nIp
	 agR45CZdcxOSdPBlI8/CccMED+PHjQRQAUY4+0PuqoNR3QJOCShUclgHR2JdJcwld0
	 tfs+RY8Bzoudr//LhdWyrdWx/E8x/x5sKXBB7YB7pI6Q3X8w4s6CYwcaXfE9KhCFp1
	 AJmu2UxXirqr/gqZDRHPp5BMhYdIwz1vME99BG258B0jwX4sIzPAoI4HhPWSUUnje+
	 GIc2dcXgGP81w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FB403808236;
	Tue, 22 Dec 2026 01:47:25 +0000 (UTC)
Subject: Re: [GIT PULL] hwmon updates for v7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261219003854.4015637-1-linux@roeck-us.net>
References: <20261219003854.4015637-1-linux@roeck-us.net>
X-PR-Tracked-List-Id: <linux-hwmon.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261219003854.4015637-1-linux@roeck-us.net>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git hwmon-for-v7.5-rc1
X-PR-Tracked-Commit-Id: cc857992480e1d4a9a945bbdcc3c63770cac488e
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: ba1c4b7c652d19279b8e3166ef0ccfc8dc7ceb61
Message-Id: <179790404402.524093.18217881246267898354.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 01:47:24 +0000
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

The pull request you sent on Fri, 18 Dec 2026 16:38:50 -0800:

> git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git hwmon-for-v7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/ba1c4b7c652d19279b8e3166ef0ccfc8dc7ceb61

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
